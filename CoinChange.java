import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

class CoinChange {
    public static void main(String[] args) {
        System.err.println(coinChange(new int[]{ 1, 2, 3, 5, 10, 15 }, 12345));
    }

    public static List<Integer> coinChange(int[] coins, int amount) {
        var memo = new ArrayList<ArrayList<Integer>>(Collections.nCopies(amount + 1, null));
        memo.set(0, new ArrayList<Integer>());
        return coinChangeImpl(memo, coins, amount);
    }

    public static ArrayList<Integer> coinChangeImpl(
        ArrayList<ArrayList<Integer>> memo,
        int[] coins,
        int amount
    ) {
        var val = memo.get(amount);
        if (val != null) {
            return val;
        }

        var poss = new ArrayList<ArrayList<Integer>>();
        for (int c : coins) {
            if (amount - c >= 0) {
                var ans = new ArrayList<Integer>(coinChangeImpl(memo, coins, amount - c));
                ans.add(c);
                poss.add(ans);
            }
        }

        var shortest = poss.get(0);
        for (var pos : poss) {
            if (shortest.size() > pos.size()) {
                shortest = pos;
            }
        }

        memo.set(amount, shortest);

        return shortest;
    }
}