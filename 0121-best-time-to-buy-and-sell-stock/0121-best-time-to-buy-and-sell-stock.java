class Solution {
    public int maxProfit(int[] stock) {
        int buy=stock[0],profit=0,sell=0;
      for(int i=1;i<stock.length;i++){
         if(buy>stock[i]){
            buy=stock[i];
         }

         if(sell<stock[i]-buy){
            sell=stock[i]-buy;
         }
      }
        return sell;
    }
}