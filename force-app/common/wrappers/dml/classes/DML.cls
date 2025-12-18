public inherited sharing class DML {

    private static Boolean mockMode = false;
    private static Boolean shouldThrowException = false;

    public static void doInsert(List<SObject> records) {

        if (!shouldExecuteDml()) return;
        insert records;
    }

    public static void doUpdate(List<SObject> records) {

        if (!shouldExecuteDml()) return;
        update records;
    }

    public static void doUpsert(List<SObject> records) {

        if (!shouldExecuteDml()) return;
        upsert records;
    }

    public static void doDelete(List<SObject> records) {

        if (!shouldExecuteDml()) return;
        delete records;
    }

    private static Boolean shouldExecuteDml() {

        if (!mockMode) {
            return true;
        }

        if (shouldThrowException) {
            shouldThrowException = false;
            throwMockDmlException();
        }

        return false;
    }

    private static void throwMockDmlException() {

        throw new DmlException('Mock DML exception');
    }

    @TestVisible
    private static void enableMock() {

        mockMode = true;
    }

    @TestVisible
    private static void enableMockException() {

        mockMode = true;
        shouldThrowException = true;
    }

    @TestVisible
    private static void disableMock() {

        mockMode = false;
        shouldThrowException = false;
    }
}

