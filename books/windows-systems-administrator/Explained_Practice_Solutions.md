# Explained solutions


### Solution A: Correct the client's resolver configuration

The direct IP connection works, and the direct DNS query to DC01 shows a correct answer. The normal lookup on the affected client does not work because the chosen resolver is not an approved internal DNS server in this example. This makes a wrong authoritative record less likely. Determine why the client is using a manually assigned DNS address, preserve the previous settings and restore the approved DNS assignment using the supported management process. Do not edit the shared file server's DNS record. Confirm the configured internal DNS addresses, query the normal name without overriding the DNS server, test TCP by name and open the ordinary share as the employee.

### Solution B: Separate a request for new authority from a fault

The observed behavior matches the approved read-only role. It is not established as a fault. The manager is permitted to read, not write. A share-level Read grant would still restrict network writes even if NTFS were changed to allow more, and broadening either permission unnecessarily affects security. Escalate the business request to the resource owner. If approved, use the intended write role and group structure, verify both permission layers, allow for refreshed credentials and test the approved write and continued denial of unrelated resources. Do not silently convert every management reader into a writer.

### Solution C: Report the actual file recovery point

The Thursday job does not protect D:\Shares, so it cannot restore the missing production documents. Tuesday 18:00 to Wednesday 18:00 is 24 hours, plus another 15 hours to Thursday 09:00, for a total of 39 hours. That exceeds the 24-hour target by 15 hours. Tell the service owner which recovery point is actually available and that newer changes may need to be reconstructed. Investigate why the file job failed and why the alert was not acted on. Correct the scope or job, and verify the recovery capability with an actual approved restore test. A green operating-system job is not proof of a green file-recovery objective.

### Solution D: Investigate time on the affected client

The same certificate works for other clients and the affected client has an incorrect date. An incorrect clock can cause certificate validity checks to fail and can also affect authentication. Check the approved time source and why this client is out of synchronization. Correct the time through the authorized procedure and verify that the client can open the normal HTTPS site without a warning, that its time is synchronized and that the correct server certificate is presented. Do not disable the browser's certificate checks or issue a replacement certificate merely because one computer's date is wrong.

### Solution E: Stop advancing the maintenance plan

A reachable management interface is not the same as an available workload with accessible storage. Node A has not yet passed the gate needed to take over the service. Restarting Node B would risk removing the currently working workload path. Tell the change owner about the failed gate, pause the next restart and involve the storage owner. Decide whether to recover Node A, return it to a supported state or reschedule the remaining maintenance. Confirm workload failover readiness and user access before proceeding. A deadline is not authorization to pretend that a verification step passed.

### Solution F: Verify the intended scope, not just the consistency of the output

The report verifier can correctly reconcile two requested rows with two successful rows. It cannot know that the approved target list was supposed to contain three computers unless that list is independently supplied and checked. Compare the task's current target list and report's requested names with the controlled inventory. Correct the scheduled action through the approved change process and rerun the read-only report with the intended scope. Confirm that DC02 appears even if its query fails, because a failed row is more informative than an omitted server. Add the expected target list or independent inventory reconciliation to the weekly review.

