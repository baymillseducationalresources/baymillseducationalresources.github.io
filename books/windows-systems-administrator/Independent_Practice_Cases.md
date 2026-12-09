# Independent practice cases


Read the situations and decide what you would do before turning to the explained solutions. The necessary observations are supplied; no laboratory is required. Write down what you know, the explanations that remain plausible and the next test or action that best distinguishes them.

### Practice A: A replacement workstation has a valid address but names fail

One new workstation at HQ can reach 10.40.10.20 on TCP 445. It has 10.40.10.115, mask 255.255.255.0 and gateway 10.40.10.1. Its ordinary internal name lookup for file01.corp.example.com returns no matching answer. A direct query to DC01 at 10.40.10.10 returns 10.40.10.20. The client's configured DNS server is 10.40.10.99. An existing workstation gets DC01 and DC02 from DHCP and works. The affected workstation's configuration shows a manually specified DNS address, while DHCP is enabled for the IP address.

1. Which part of the operation works, and which does not?

2. What evidence distinguishes an incorrect internal DNS record from a client DNS configuration problem?

3. What is the smallest useful correction? How would you verify that it worked?

### Practice B: Why is a saved document still read-only?

A manager reports that Reports opens but she cannot save changes. An administrator can save a test file. The manager belongs to GG_Management, which is nested into DL_Reports_R. The share grants this resource group Read, and the folder grants it Read and Execute. Finance staff using the approved write group can edit the same type of document. The manager says she used to send edits to Finance by email but now wants to update the file directly.

1. Is the evidence sufficient to establish a failed system?

2. Would changing the NTFS permission alone necessarily allow the requested write?

3. Who should approve the next action? What would you test if a new write role is approved?

### Practice C: A backup has a green status but the objective was missed

The production file recovery target is 24 hours. At 09:00 Thursday FILE01 fails. The backup dashboard shows success at 08:00 Thursday for a job protecting the operating-system drive only. The most recent usable recovery point for D:\Shares is Tuesday 18:00. The Wednesday file backup failed, and the failure alert was not acknowledged. A technician proposes using the Thursday job because it has the latest green mark.

1. What information is missing from the newest backup?

2. Calculate the age of the latest usable file recovery point. Is it within the target?

3. What should be communicated to the service owner and what would improve the backup process?

### Practice D: The web server responds, but only one client reports a certificate error

APP01 resolves to the correct address from all tested clients. TCP 443 succeeds. Two employees open the intended HTTPS site without warnings. One employee sees a not-yet-valid certificate warning. The client shows a local date several months earlier than the current date, while the same certificate presented to another employee is within its valid period. No certificate renewal change occurred that day.

1. Is there enough evidence to replace the server's certificate?

2. What dependency should be investigated on the affected client?

3. What verification establishes that the correction was successful without bypassing certificate validation?

### Practice E: A second maintenance restart is proposed

A future approved two-node failover cluster has a healthy witness. The service was moved to Node B while Node A was restarted. Node A is now responding to management, but the workload's required storage path on Node A is still offline. The next planned step is restarting Node B. The business has an agreed maintenance window ending in thirty minutes.

1. Is a successful management connection sufficient to start Node B's maintenance?

2. What assumptions would be dangerous?

3. What should the change owner do with the schedule and verification?

### Practice F: The report says Complete, but a server name is missing

Ian's weekly automation has an approved target list of FILE01, APP01 and DC02. The CSV contains two rows, FILE01 and APP01, both marked OK. The JSON summary reports Requested 2, Succeeded 2, Failed 0 and Complete. The report verifier reconciles the summary and row count successfully. The target list in the scheduled task was recently edited.

1. Is the report verifier wrong to accept those counts?

2. What has not been established by the summary?

3. What check would prevent this issue from being mistaken for complete coverage?

