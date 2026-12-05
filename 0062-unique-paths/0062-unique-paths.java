class Solution {
    public static int call(int i,int j,int n,int m, Map<String,Integer> map){
        if(i==n-1 && j==m-1)  return 1;
        if(i>=n || j>=m) return 0;
        String str=i+" "+j;
        if(map.containsKey(str)){
            return map.get(str);
        }
        int d=call(i+1,j,n,m,map);
        int l=call(i,j+1,n,m,map);
        map.put(str,d+l);
        return d+l;
    }
    public int uniquePaths(int m, int n) {
       Map<String,Integer> map=new HashMap<>();
       return call(0,0,m,n,map);
    }
}