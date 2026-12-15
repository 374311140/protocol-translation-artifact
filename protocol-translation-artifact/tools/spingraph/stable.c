// Stable-configuration quotient of a SPIN state graph dumped by spingraph.py.
// usage: stable <dir> <num_endpoints>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef struct { uint64_t *k; int64_t *v; uint64_t m; } HT;
static void ht_init(HT*t,int lg){t->m=(1ULL<<lg)-1;t->k=calloc(t->m+1,8);t->v=malloc((t->m+1)*8);}
static int64_t ht_get(HT*t,uint64_t k){uint64_t i=(k*0x9E3779B97F4A7C15ULL)&t->m;while(t->k[i]){if(t->k[i]==k)return t->v[i];i=(i+1)&t->m;}return -1;}
static int ht_put(HT*t,uint64_t k,int64_t v){uint64_t i=(k*0x9E3779B97F4A7C15ULL)&t->m;while(t->k[i]){if(t->k[i]==k)return 0;i=(i+1)&t->m;}t->k[i]=k;t->v[i]=v;return 1;}
static uint64_t shash(const char*s){uint64_t h=1469598103934665603ULL;while(*s){h^=(unsigned char)*s++;h*=1099511628211ULL;}return h?h:1;}
int main(int argc,char**argv){
  char p[4096]; int E=atoi(argv[2]);
  snprintf(p,sizeof p,"%s/nodes.txt",argv[1]); FILE*fn=fopen(p,"r");
  int64_t cap=1<<20,n=0,cap2=1<<20; int32_t*dd=malloc(cap2*4); uint64_t*hs=malloc(cap*8); int32_t*oid=malloc(cap*4); char*st=malloc(cap);
  HT nodes; ht_init(&nodes,26); HT obs; ht_init(&obs,24);
  char **ostr=malloc(sizeof(char*)*(1<<24)); int64_t no=0;
  static char line[1<<16];
  while(fgets(line,sizeof line,fn)){
    size_t L=strlen(line); if(L&&line[L-1]=='\n')line[--L]=0;
    if(n==cap){cap*=2;hs=realloc(hs,cap*8);oid=realloc(oid,cap*4);st=realloc(st,cap);}
    uint64_t h=strtoull(line,0,16); char*o=line+17;
    // stable iff first E fields are >=0
    char*q=o; int stable=1; for(int e=0;e<E;e++){ long v=strtol(q,&q,10); if(v<0)stable=0; /* skip locals of endpoint handled by caller layout */ }
    uint64_t sh=shash(o); int64_t id=ht_get(&obs,sh);
    if(id<0){id=no; ostr[no++]=strdup(o); ht_put(&obs,sh,id);}  // 64-bit string hash; collisions negligible
    // data part (everything after the E label fields)
    char*dq=o; for(int e=0;e<E;e++){ strtol(dq,&dq,10);} uint64_t dh=shash(dq); int64_t did=ht_get(&obs,dh^0x5bd1e995ULL);
    if(did<0){did=no; ostr[no++]=strdup(dq); ht_put(&obs,dh^0x5bd1e995ULL,did);}
    if(n==cap2){cap2*=2;dd=realloc(dd,cap2*4);} dd[n]=(int32_t)did;
    hs[n]=h; oid[n]=(int32_t)id; st[n]=stable; ht_put(&nodes,h,n); n++;
  }
  fclose(fn);
  snprintf(p,sizeof p,"%s/edges.bin",argv[1]); FILE*fe=fopen(p,"rb");
  fseek(fe,0,SEEK_END); int64_t ne=ftell(fe)/16; fseek(fe,0,SEEK_SET);
  int32_t*src=malloc(ne*4),*dst=malloc(ne*4); uint64_t buf[2]; int64_t k=0,miss=0;
  while(fread(buf,8,2,fe)==2){int64_t a=ht_get(&nodes,buf[0]),b=ht_get(&nodes,buf[1]); if(a<0||b<0){miss++;continue;} src[k]=a;dst[k]=b;k++;}
  fclose(fe); ne=k;
  int64_t*off=calloc(n+1,8); for(int64_t i=0;i<ne;i++)off[src[i]+1]++; for(int64_t i=0;i<n;i++)off[i+1]+=off[i];
  int32_t*adj=malloc(ne*4); int64_t*pos=malloc(n*8); memcpy(pos,off,n*8); for(int64_t i=0;i<ne;i++)adj[pos[src[i]]++]=dst[i];
  free(src);free(dst);free(pos);
  int64_t nst=0; for(int64_t i=0;i<n;i++) nst+=st[i];
  fprintf(stderr,"nodes %ld edges %ld missing %ld stable_nodes %ld obs %ld\n",(long)n,(long)ne,(long)miss,(long)nst,(long)no);
  HT pairs; ht_init(&pairs,26); int32_t*stamp=calloc(n,4); int32_t*stk=malloc(n*4);
  snprintf(p,sizeof p,"%s/sedges.txt",argv[1]); FILE*fo=fopen(p,"w");
  int skipE = argc>3 && strcmp(argv[3],"noE")==0;
  for(int64_t s=-1;s<n && !skipE;s++){
    int64_t from = s<0?0:s; if(s>=0 && !st[s]) continue;
    int32_t mark=(int32_t)(s+2); int sp=0;
    // successors of 'from'
    for(int64_t e=off[from];e<off[from+1];e++) { int32_t t=adj[e]; if(stamp[t]!=mark){stamp[t]=mark;stk[sp++]=t;} }
    if(s<0 && st[0]) { fprintf(fo,"I %d\n",oid[0]); }
    while(sp){ int32_t t=stk[--sp];
      if(st[t]){ if(s<0){ uint64_t key=((uint64_t)0xFFFFFFFFULL<<32)|(uint32_t)oid[t]; if(ht_put(&pairs,key,1)) fprintf(fo,"I %d\n",oid[t]); }
                 else if(oid[s]!=oid[t]) { uint64_t key=((uint64_t)(uint32_t)oid[s]<<32)|(uint32_t)oid[t]; if(ht_put(&pairs,key+1,1)) fprintf(fo,"E %d %d\n",oid[s],oid[t]); } continue; }
      for(int64_t e=off[t];e<off[t+1];e++){ int32_t u=adj[e]; if(stamp[u]!=mark){stamp[u]=mark;stk[sp++]=u;} } }
  }
  // one-step relations: D = direct label-to-label steps, V = data-level changes, R = reachable data
  for(int64_t u=0;u<n;u++) for(int64_t e=off[u];e<off[u+1];e++){ int32_t v=adj[e];
     if(st[u]&&st[v]&&oid[u]!=oid[v]){ uint64_t key=(((uint64_t)(uint32_t)oid[u]<<32)|(uint32_t)oid[v])^0xD00D000000000000ULL; if(ht_put(&pairs,key,1)) fprintf(fo,"D %d %d\n",oid[u],oid[v]); }
     if(dd[u]!=dd[v]){ uint64_t key=(((uint64_t)(uint32_t)dd[u]<<32)|(uint32_t)dd[v])^0xDA7A000000000000ULL; if(ht_put(&pairs,key,1)) fprintf(fo,"V %d %d\n",dd[u],dd[v]); } }
  for(int64_t i=0;i<n;i++){ uint64_t key=((uint64_t)0xFFFFFFFCULL<<32)|(uint32_t)dd[i]; if(ht_put(&pairs,key,1)) fprintf(fo,"R %d\n",dd[i]); }
  // terminal (no successor) nodes
  for(int64_t i=0;i<n;i++) if(off[i]==off[i+1]) { uint64_t key=((uint64_t)0xFFFFFFFEULL<<32)|(uint32_t)oid[i]; if(ht_put(&pairs,key,1)) fprintf(fo,"T %d %d\n",oid[i],st[i]); }
  // stable configurations
  for(int64_t i=0;i<n;i++) if(st[i]) { uint64_t key=((uint64_t)0xFFFFFFFDULL<<32)|(uint32_t)oid[i]; if(ht_put(&pairs,key,1)) fprintf(fo,"S %d\n",oid[i]); }
  fclose(fo);
  snprintf(p,sizeof p,"%s/obs.txt",argv[1]); fo=fopen(p,"w"); for(int64_t i=0;i<no;i++) fprintf(fo,"%ld %s\n",(long)i,ostr[i]); fclose(fo);
  return 0;
}
