// Explicit CTL evaluation and counterexample replay on a SPIN state graph
// dumped by spingraph.py (nodes.txt + edges.bin).  Terminal states get a
// self-loop (Kripke completion, as SPIN/NuSMV stutter-extend finite runs).
//   ctlgraph <dir> ctl  "<prefix formula>" ...
//      formula tokens: AG EF EX AX ! & | ->  and atoms  = <field> <value>
//   ctlgraph <dir> replay <tracefile>
//      tracefile: one observation per line (same format as nodes.txt minus hash);
//      a line "LOOP" marks the start of the cycle of a lasso trace.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef struct { uint64_t *k; int64_t *v; uint64_t m; } HT;
static void ht_init(HT*t,int lg){t->m=(1ULL<<lg)-1;t->k=calloc(t->m+1,8);t->v=malloc((t->m+1)*8);}
static int64_t ht_get(HT*t,uint64_t k){uint64_t i=(k*0x9E3779B97F4A7C15ULL)&t->m;while(t->k[i]){if(t->k[i]==k)return t->v[i];i=(i+1)&t->m;}return -1;}
static void ht_put(HT*t,uint64_t k,int64_t v){uint64_t i=(k*0x9E3779B97F4A7C15ULL)&t->m;while(t->k[i]){if(t->k[i]==k){t->v[i]=v;return;}i=(i+1)&t->m;}t->k[i]=k;t->v[i]=v;}
static int64_t n=0, ne=0; static char **fld; static int nf; // per node: fields packed as strings
static char **obsstr; static int64_t *off,*roff; static int32_t *adj,*radj;
static uint64_t shash(const char*s){uint64_t h=1469598103934665603ULL;while(*s){h^=(unsigned char)*s++;h*=1099511628211ULL;}return h?h:1;}
static uint32_t *oid; // observation id per node
static char **ostr; static int64_t no=0; static HT ot;
static void load(const char*dir){
  char p[4096]; snprintf(p,sizeof p,"%s/nodes.txt",dir); FILE*fn=fopen(p,"r");
  int64_t cap=1<<20; uint64_t*hs=malloc(cap*8); oid=malloc(cap*4); HT nodes; ht_init(&nodes,26); ht_init(&ot,24);
  ostr=malloc(sizeof(char*)*(1<<24));
  static char line[1<<16];
  while(fgets(line,sizeof line,fn)){ size_t L=strlen(line); if(L&&line[L-1]=='\n')line[--L]=0;
    if(n==cap){cap*=2;hs=realloc(hs,cap*8);oid=realloc(oid,cap*4);}
    uint64_t h=strtoull(line,0,16); char*o=line+17; while(*o==' ')o++;
    uint64_t sh=shash(o); int64_t id=ht_get(&ot,sh); if(id<0){id=no;ostr[no++]=strdup(o);ht_put(&ot,sh,id);}
    hs[n]=h; oid[n]=id; ht_put(&nodes,h,n); n++; }
  fclose(fn);
  snprintf(p,sizeof p,"%s/edges.bin",dir); FILE*fe=fopen(p,"rb"); fseek(fe,0,SEEK_END); int64_t m=ftell(fe)/16; fseek(fe,0,SEEK_SET);
  int32_t*s=malloc(m*4),*d=malloc(m*4); uint64_t b[2];
  while(fread(b,8,2,fe)==2){int64_t x=ht_get(&nodes,b[0]),y=ht_get(&nodes,b[1]); if(x<0||y<0)continue; s[ne]=x;d[ne]=y;ne++;}
  fclose(fe); free(nodes.k); free(nodes.v); free(hs);
  off=calloc(n+2,8); roff=calloc(n+2,8);
  for(int64_t i=0;i<ne;i++){off[s[i]+1]++;roff[d[i]+1]++;}
  for(int64_t i=0;i<n;i++){off[i+1]+=off[i];roff[i+1]+=roff[i];}
  adj=malloc(ne*4); radj=malloc(ne*4); int64_t*pa=malloc(n*8),*pr=malloc(n*8); memcpy(pa,off,n*8); memcpy(pr,roff,n*8);
  for(int64_t i=0;i<ne;i++){adj[pa[s[i]]++]=d[i]; radj[pr[d[i]]++]=s[i];}
  free(s);free(d);free(pa);free(pr);
  fprintf(stderr,"loaded %ld nodes %ld edges %ld observations\n",(long)n,(long)ne,(long)no);
}
// field k of observation string
static int field_eq(const char*o,int k,const char*val){ const char*p=o; for(int i=0;i<k;i++){ p=strchr(p,' '); if(!p) return 0; p++; } size_t L=strlen(val); return strncmp(p,val,L)==0 && (p[L]==' '||p[L]==0); }
static char **tok; static int ntok, ti;
static uint8_t* eval(void);
static uint8_t* newset(void){ return calloc(n,1); }
static uint8_t* EF(uint8_t*p){ uint8_t*r=newset(); int32_t*q=malloc(n*4); int64_t h=0,t=0;
  for(int64_t i=0;i<n;i++) if(p[i]){r[i]=1;q[t++]=i;}
  while(h<t){int32_t v=q[h++]; for(int64_t e=roff[v];e<roff[v+1];e++){int32_t u=radj[e]; if(!r[u]){r[u]=1;q[t++]=u;}}}
  free(q); return r; }
static uint8_t* EX(uint8_t*p){ uint8_t*r=newset(); for(int64_t u=0;u<n;u++){ if(off[u]==off[u+1]) { r[u]=p[u]; continue; } for(int64_t e=off[u];e<off[u+1];e++) if(p[adj[e]]){r[u]=1;break;} } return r; }
static uint8_t* NOT(uint8_t*p){ for(int64_t i=0;i<n;i++) p[i]=!p[i]; return p; }
static uint8_t* eval(void){
  char*t=tok[ti++];
  if(!strcmp(t,"AG")){ uint8_t*a=eval(); uint8_t*r=NOT(EF(NOT(a))); free(a); return r; }
  if(!strcmp(t,"EF")){ uint8_t*a=eval(); uint8_t*r=EF(a); free(a); return r; }
  if(!strcmp(t,"EX")){ uint8_t*a=eval(); uint8_t*r=EX(a); free(a); return r; }
  if(!strcmp(t,"AX")){ uint8_t*a=eval(); uint8_t*r=NOT(EX(NOT(a))); free(a); return r; }
  if(!strcmp(t,"!")){ return NOT(eval()); }
  if(!strcmp(t,"&")||!strcmp(t,"|")||!strcmp(t,"->")){ uint8_t*a=eval(),*b=eval(); for(int64_t i=0;i<n;i++){ a[i] = t[0]=='&' ? (a[i]&&b[i]) : t[0]=='|' ? (a[i]||b[i]) : (!a[i]||b[i]); } free(b); return a; }
  if(!strcmp(t,"=")){ int k=atoi(tok[ti++]); char*v=tok[ti++]; uint8_t*ok=calloc(no,1); for(int64_t o=0;o<no;o++) ok[o]=field_eq(ostr[o],k,v); uint8_t*r=newset(); for(int64_t i=0;i<n;i++) r[i]=ok[oid[i]]; free(ok); return r; }
  if(!strcmp(t,"TRUE")){ uint8_t*r=newset(); memset(r,1,n); return r; }
  fprintf(stderr,"bad token %s\n",t); exit(2);
}
// ---- replay: stutter-insensitive lasso/prefix matching on the product graph
static int replay(const char*file){
  FILE*f=fopen(file,"r"); static char line[1<<16]; char**T=malloc(sizeof(char*)*100000); int k=0, loop=-1;
  int pendloop=0;
  while(fgets(line,sizeof line,f)){ size_t L=strlen(line); if(L&&line[L-1]=='\n')line[--L]=0; if(!strcmp(line,"LOOP")){pendloop=1;continue;}
    if(k>0 && !strcmp(T[k-1],line)) { if(pendloop){loop=k-1;pendloop=0;} continue; }
    if(pendloop){loop=k;pendloop=0;} T[k++]=strdup(line); }
  fclose(f);
  int64_t *tid=malloc(k*8); for(int i=0;i<k;i++){ tid[i]=ht_get(&ot,shash(T[i])); }
  for(int i=0;i<k;i++) if(tid[i]<0){ printf("observation %d never occurs in the graph: %s\n",i,T[i]); return 1; }
  // product BFS over (node, index); index advances when the next observation is reached
  HT seen; ht_init(&seen,26); int64_t cap=1<<20,h=0,t=0; uint64_t*q=malloc(cap*8);
  int64_t root=0; if(oid[root]!=tid[0]){ /* skip unobserved start-up: find any node with obs T[0] reachable from root */ }
  // start: all nodes reachable from root before the first observation change are allowed
  uint64_t start=((uint64_t)root<<20)|0; // index 0 meaning "waiting for T[0]"
  #define KEY(v,i) (((uint64_t)(v)<<20)|(uint64_t)(i))
  ht_put(&seen,KEY(root,0),1); q[t++]=KEY(root,0);
  int maxidx=0; int64_t hitnode=-1;
  int64_t wrapedges=0;
  // index semantics: state (v,i) means T[0..i-1] matched and T[i] is current (i>=1), or i==0 (before T[0])
  while(h<t){ uint64_t x=q[h++]; int64_t v=x>>20; int i=x&0xFFFFF;
    int cur = (i==0) ? -1 : i-1; // current observation index
    if(i==0 && oid[v]==tid[0]) { i=1; cur=0; }
    if(cur>maxidx) maxidx=cur;
    if(cur==k-1 && loop<0){ hitnode=v; break; }
    for(int64_t e=off[v];e<off[v+1];e++){ int32_t u=adj[e]; int j;
      if(cur<0){ if(oid[u]==tid[0]) j=1; else if(strstr(ostr[oid[u]],"-2")||strchr(ostr[oid[u]],'x')) j=0; else continue; }
      else if(oid[u]==tid[cur]) j=i;
      else if(cur+1<k && oid[u]==tid[cur+1]) j=i+1;
      else if(loop>=0 && cur==k-1 && oid[u]==tid[loop]) { j=loop+1; wrapedges++; }
      else continue;
      uint64_t y=KEY(u,j); if(ht_get(&seen,y)<0){ ht_put(&seen,y,1); if(t==cap){cap*=2;q=realloc(q,cap*8);} q[t++]=y; } } }
  if(loop<0){ printf(hitnode>=0? "REPLAY OK: finite trace (%d observations) is realised by the source model\n" : "REPLAY FAILED: matched up to observation %d of %d\n", hitnode>=0?k:maxidx, k); return hitnode<0; }
  // lasso: need a cycle in the product through a wrap edge; check that some product state with index loop+1 reached via wrap can reach itself
  // simple check: from every reached product state with index==loop+1, DFS within product to see whether it returns
  int found=0;
  for(int64_t s0=0;s0<t && !found;s0++){ uint64_t x=q[s0]; int i=x&0xFFFFF; if(i!=loop+1) continue;
    HT vis; ht_init(&vis,20); int64_t cap2=1<<16,h2=0,t2=0; uint64_t*q2=malloc(cap2*8); q2[t2++]=x; ht_put(&vis,x,1);
    while(h2<t2 && !found){ uint64_t z=q2[h2++]; int64_t v=z>>20; int ii=z&0xFFFFF; int cur=ii-1;
      for(int64_t e=off[v];e<off[v+1];e++){ int32_t u=adj[e]; int j;
        if(oid[u]==tid[cur]) j=ii; else if(cur+1<k && oid[u]==tid[cur+1]) j=ii+1; else if(cur==k-1 && oid[u]==tid[loop]) j=loop+1; else continue;
        uint64_t y=KEY(u,j); if(y==x && !(j==ii && cur!=k-1 && 0)){ found=1; break; }
        if(ht_get(&vis,y)<0){ ht_put(&vis,y,1); if(t2==cap2){cap2*=2;q2=realloc(q2,cap2*8);} q2[t2++]=y; } }
      if(off[v]==off[v+1] && cur==k-1 && loop==k-1 && oid[v]==tid[loop]) found=1; // terminal self-loop
    }
    free(vis.k);free(vis.v);free(q2);
    if(s0>200000) break;
  }
  printf(found? "REPLAY OK: lasso trace (prefix %d, cycle %d observations) is realised by the source model\n" : "REPLAY FAILED: prefix matched up to %d of %d, cycle not closed\n", found?loop:maxidx, found?k-loop:k);
  return !found;
}
int main(int argc,char**argv){
  load(argv[1]);
  if(!strcmp(argv[2],"ctl")){ for(int a=3;a<argc;a++){ char*f=strdup(argv[a]); tok=malloc(sizeof(char*)*4096); ntok=0; for(char*s=strtok(f," ");s;s=strtok(0," ")) tok[ntok++]=s; ti=0; uint8_t*r=eval(); printf("%s : %s\n", r[0]?"true":"false", argv[a]); free(r);} return 0; }
  if(!strcmp(argv[2],"replay")) return replay(argv[3]);
  if(!strcmp(argv[2],"dump")){ char*f=strdup(argv[3]); tok=malloc(sizeof(char*)*4096); ntok=0; for(char*s=strtok(f," ");s;s=strtok(0," ")) tok[ntok++]=s; ti=0; uint8_t*r=eval();
    // reachable-from-root restriction
    uint8_t*reach=calloc(n,1); int32_t*q=malloc(n*4); int64_t h=0,t=0; reach[0]=1;q[t++]=0; while(h<t){int32_t v=q[h++]; for(int64_t e=off[v];e<off[v+1];e++){int32_t u=adj[e]; if(!reach[u]){reach[u]=1;q[t++]=u;}}}
    int64_t c=0; uint8_t*seenobs=calloc(no,1); int64_t distinct=0; int lim=atoi(argv[4]);
    for(int64_t i=0;i<n;i++) if(r[i]&&reach[i]){ c++; if(!seenobs[oid[i]]){seenobs[oid[i]]=1; distinct++; if(distinct<=lim) printf("%s\n",ostr[oid[i]]);} }
    printf("nodes %ld distinct observations %ld\n",(long)c,(long)distinct); return 0; }
  return 1;
}
