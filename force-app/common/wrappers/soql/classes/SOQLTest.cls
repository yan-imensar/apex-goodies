@IsTest
private class SOQLTest {
    
    @IsTest
    static void testToListWithMock() {

        Account mockAcc = new Account(Id = new FakeId().getForType(Account.SObjectType), Name = 'Test Account');
        SOQL.setMock(new List<Account>{ mockAcc });
        
        List<Account> accounts = (List<Account>) SOQL.of([SELECT Id, Name FROM Account]).toList();
        
        System.assertEquals(1, accounts.size());
        System.assertEquals('Test Account', accounts[0].Name);
    }
    
    @IsTest
    static void testToListEmpty() {

        SOQL.setMock(new List<Account>());

        List<Account> accounts = (List<Account>) SOQL.of([SELECT Id FROM Account]).toList();
        
        System.assertEquals(0, accounts.size());
    }
    
    @IsTest
    static void testToMap() {

        Account mockAcc1 = new Account(Id = new FakeId().getForType(Account.SObjectType), Name = 'Account 1');
        Account mockAcc2 = new Account(Id = new FakeId().getForType(Account.SObjectType), Name = 'Account 2');
        SOQL.setMock(new List<Account>{ mockAcc1, mockAcc2 });
        
        Map<Id, Account> accountsMap = (Map<Id, Account>) SOQL.of([SELECT Id, Name FROM Account]).toMap();
        
        System.assertEquals(2, accountsMap.size());
        System.assertEquals('Account 1', accountsMap.get(mockAcc1.Id).Name);
        System.assertEquals('Account 2', accountsMap.get(mockAcc2.Id).Name);
    }
    
    @IsTest
    static void testToListWithoutMock() {

        List<Account> accounts = (List<Account>) SOQL.of([SELECT Id FROM Account]).toList();
        System.assertEquals(0, accounts.size());
    }
    
    @IsTest
    static void testToMapEmpty() {

        SOQL.setMock(new List<Account>());
        Map<Id, Account> accountsMap = (Map<Id, Account>) SOQL.of([SELECT Id FROM Account]).toMap();
        System.assertEquals(0, accountsMap.size());
    }
    
    @IsTest
    static void testToMapWithNullType() {

        List<SObject> emptyList = new List<SObject>();
        Map<Id, SObject> resultMap = SOQL.of(emptyList).toMap();
        System.assertEquals(0, resultMap.size());
    }
}

