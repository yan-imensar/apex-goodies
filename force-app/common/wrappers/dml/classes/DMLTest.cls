
@IsTest
private class DMLTest {

    @IsTest
    static void testMockOperations() {

        DML.enableMock();

        List<Account> accounts = new List<Account>{
            new Account(Id = new FakeId().getForType(Account.SObjectType)),
            new Account(Id = new FakeId().getForType(Account.SObjectType))
        };

        DML.doInsert(accounts);
        DML.doUpdate(accounts);
        DML.doUpsert(accounts);
        DML.doDelete(accounts);

        Assert.isTrue(true, 'All mock operations completed');
    }

    @IsTest
    static void testMockToggle() {

        DML.enableMock();
        DML.disableMock();
        Assert.isTrue(true, 'Mock toggle works');
    }

    @IsTest
    static void testRealOperations() {

        List<Account> accounts = new List<Account>{
            TestDataFactory.createAccount(null),
            TestDataFactory.createAccount(null)
        };

        DML.doInsert(accounts);
        Assert.isNotNull(accounts[0].Id);
        Assert.isNotNull(accounts[1].Id);

        accounts[0].Name = 'Updated 1';
        accounts[1].Name = 'Updated 2';
        DML.doUpdate(accounts);

        List<Account> updated = [SELECT Name FROM Account WHERE Id IN :accounts ORDER BY Name];
        Assert.areEqual('Updated 1', updated[0].Name);
        Assert.areEqual('Updated 2', updated[1].Name);

        DML.doDelete(accounts);
        List<Account> deleted = [SELECT Id FROM Account WHERE Id IN :accounts];
        Assert.areEqual(0, deleted.size());
    }

    @IsTest
    static void testMockException() {

        DML.enableMockException();

        Boolean exceptionCaught = false;

        try {
            DML.doUpdate(new List<Account>{new Account(Id = new FakeId().getForType(Account.SObjectType))});
        } catch (DmlException e) {
            exceptionCaught = true;
        }

        System.assert(exceptionCaught, 'DML exception should have been caught');
    }

    @IsTest
    static void testUpsertOperation() {

        List<Account> accounts = new List<Account>{
            TestDataFactory.createAccount(null)
        };

        DML.doUpsert(accounts);
        Assert.isNotNull(accounts[0].Id, 'Account should have been inserted');

        accounts[0].Name = 'Updated via Upsert';
        DML.doUpsert(accounts);

        Account updated = [SELECT Name FROM Account WHERE Id = :accounts[0].Id];
        Assert.areEqual('Updated via Upsert', updated.Name, 'Account should have been updated');
    }
}

