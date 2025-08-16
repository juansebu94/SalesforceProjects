public without sharing class AutoRejectApprovalProcess {
    @InvocableMethod(label='Auto Reject Approval Process' description='Rejects approval processes for given record Ids')
    public static void autoReject(List<Id> recordIds) {
        System.debug('++++recordIds: ' + recordIds);
        if (!recordIds.isEmpty()) {
            List<ProcessInstanceWorkitem> workItems = [
                SELECT Id, ProcessInstance.TargetObjectId, ProcessInstance.Status
                FROM ProcessInstanceWorkitem
            ];
            System.debug('workItems: ' + workItems);
            List<Approval.ProcessWorkitemRequest> requests = new List<Approval.ProcessWorkitemRequest>();
    
            for (ProcessInstanceWorkitem objWorkItem : workItems) {
                if (objWorkItem.ProcessInstance.Status == 'Pending') {
                    Approval.ProcessWorkitemRequest req = new Approval.ProcessWorkitemRequest();
                    req.setComments('Auto-rechazado después de SLA de 42 horas.');
                    req.setAction('Reject');
                    req.setWorkitemId(objWorkItem.Id);
                    requests.add(req);
                }
            }
    
            if (!requests.isEmpty()) {
                Approval.process(requests, true);
            }
        }
    }
}