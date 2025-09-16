/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
private class RestrictContactByName_Test {

    @isTest
    private static void myUnitTest() {
        List<Contact> contacts = TestDataFactory.createContacts();

        Test.startTest();
        List<Database.SaveResult> results = Database.insert(contacts, false);
        Test.stopTest();

        for(Database.SaveResult result : results) {
            Assert.isTrue(result.isSuccess(),'Result is not successful!');
            Assert.isFalse(result.getErrors().size() > 0, 'Error!');
            Assert.areEqual('INVALIDNAME', result.getErrors()[0].getMessage());
        }

    }
}