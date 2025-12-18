
public inherited sharing class SOQL {
    
    private List<SObject> records;
    private SObjectType sObjType;
    private static List<List<SObject>> mockQueue = new List<List<SObject>>();
    
    private SOQL(List<SObject> records, SObjectType sObjType) {

        this.records = records;
        this.sObjType = sObjType;
    }
    
    public static SOQL of(List<SObject> records) {

        SObjectType sobjType = records.getSObjectType();
        if (!mockQueue.isEmpty()) {
            List<SObject> mockRecords = mockQueue.remove(0);
            return new SOQL(mockRecords, sobjType);
        }
        return new SOQL(records, sobjType);
    }
    
    public List<SObject> toList() {

        return records;
    }
    
    public Map<Id, SObject> toMap() {

        if (sObjType == null) {
            return new Map<Id, SObject>();
        }
        Map<Id, SObject> resultMap = (Map<Id, SObject>) Type.forName('Map<Id,' + sObjType + '>').newInstance();
        resultMap.putAll(records);
        return resultMap;
    }
    
    @TestVisible
    private static void setMock(List<SObject> mockRecords) {

        mockQueue.add(mockRecords);
    }
}
