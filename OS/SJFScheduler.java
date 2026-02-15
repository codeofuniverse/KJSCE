
import java.util.*;

public class SJFScheduler {

    static class Process {

        int pid, at, bt, ct, tat, wt;
        boolean completed;

        Process(int pid, int at, int bt) {
            this.pid = pid;
            this.at = at;
            this.bt = bt;
            this.completed = false;
        }
    }

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter total number of processes: ");
        int n = scanner.nextInt();

        List<Process> processList = new ArrayList<>();

        for (int i = 0; i < n; i++) {
            System.out.println("\nEnter details for Process P" + i);
            System.out.print("Arrival Time  : ");
            int at = scanner.nextInt();
            System.out.print("Burst Time    : ");
            int bt = scanner.nextInt();

            processList.add(new Process(i, at, bt));
        }

        calculateSJF(processList, n);

        scanner.close();
    }

    private static void calculateSJF(List<Process> processes, int n) {

        int currentTime = 0;
        int completedCount = 0;
        float totalTAT = 0, totalWT = 0;

        System.out.println("\n==================== SJF Scheduling Result ====================\n");
        System.out.printf("%-8s %-10s %-10s %-12s %-12s %-10s\n",
                "PID", "AT", "BT", "CT", "TAT", "WT");
        System.out.println("---------------------------------------------------------------");

        while (completedCount < n) {

            Process selectedProcess = null;
            int minBurst = Integer.MAX_VALUE;

            for (Process p : processes) {
                if (!p.completed && p.at <= currentTime) {

                    if (p.bt < minBurst) {
                        minBurst = p.bt;
                        selectedProcess = p;

                    } else if (p.bt == minBurst) {
                        if (selectedProcess != null && p.at < selectedProcess.at) {
                            selectedProcess = p;
                        }
                    }
                }
            }

            if (selectedProcess == null) {
                currentTime++;
            } else {

                currentTime += selectedProcess.bt;

                selectedProcess.ct = currentTime;
                selectedProcess.tat = selectedProcess.ct - selectedProcess.at;
                selectedProcess.wt = selectedProcess.tat - selectedProcess.bt;
                selectedProcess.completed = true;

                completedCount++;

                totalTAT += selectedProcess.tat;
                totalWT += selectedProcess.wt;

                System.out.printf("%-8d %-10d %-10d %-12d %-12d %-10d\n",
                        selectedProcess.pid,
                        selectedProcess.at,
                        selectedProcess.bt,
                        selectedProcess.ct,
                        selectedProcess.tat,
                        selectedProcess.wt);
            }
        }

        System.out.println("---------------------------------------------------------------");
        System.out.printf("Average Turnaround Time : %.2f\n", totalTAT / n);
        System.out.printf("Average Waiting Time    : %.2f\n", totalWT / n);
    }
}
