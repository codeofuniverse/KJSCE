
import java.util.*;

public class FCFSScheduler {

    static class Process {

        int pid, at, bt, ct, tat, wt;

        Process(int pid, int at, int bt) {
            this.pid = pid;
            this.at = at;
            this.bt = bt;
        }
    }

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter total number of processes: ");
        int n = scanner.nextInt();

        Process[] processList = new Process[n];

        for (int i = 0; i < n; i++) {
            System.out.println("\nEnter details for Process P" + i);
            System.out.print("Arrival Time  : ");
            int at = scanner.nextInt();
            System.out.print("Burst Time    : ");
            int bt = scanner.nextInt();

            processList[i] = new Process(i, at, bt);
        }

        // Sorting by Arrival Time (FCFS Rule)
        Arrays.sort(processList, Comparator.comparingInt(p -> p.at));

        calculateFCFS(processList, n);

        scanner.close();
    }

    private static void calculateFCFS(Process[] processes, int n) {

        int currentTime = 0;
        float totalTAT = 0, totalWT = 0;

        System.out.println("\n==================== FCFS Scheduling Result ====================\n");
        System.out.printf("%-8s %-10s %-10s %-12s %-12s %-10s\n",
                "PID", "AT", "BT", "CT", "TAT", "WT");
        System.out.println("---------------------------------------------------------------");

        for (Process p : processes) {

            if (currentTime < p.at) {
                currentTime = p.at;
            }

            p.ct = currentTime + p.bt;
            p.tat = p.ct - p.at;
            p.wt = p.tat - p.bt;

            currentTime = p.ct;

            totalTAT += p.tat;
            totalWT += p.wt;

            System.out.printf("%-8d %-10d %-10d %-12d %-12d %-10d\n",
                    p.pid, p.at, p.bt, p.ct, p.tat, p.wt);
        }

        System.out.println("---------------------------------------------------------------");
        System.out.printf("Average Turnaround Time : %.2f\n", totalTAT / n);
        System.out.printf("Average Waiting Time    : %.2f\n", totalWT / n);
    }
}
