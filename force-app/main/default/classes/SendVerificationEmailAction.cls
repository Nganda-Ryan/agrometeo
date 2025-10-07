public class SendVerificationEmailAction {
	@InvocableMethod(label='Send Verification Email' category='Email' description='Send Emails to users to verify their email address')
    public static void sendEmail(List<FlowInput> inputs){
        for(FlowInput inp: inputs){
            System.UserManagement.sendAsyncEmailConfirmation(
                inp.userId, 
                inp.emailTemplateId, 
                inp.networkId, 
                inp.landingPageUrl
            );
        }
    }
    
    public class FlowInput{
        @InvocableVariable(required=true) public Id userId;
        @InvocableVariable public Id emailTemplateId;
        @InvocableVariable public Id networkId;
        @InvocableVariable public String landingPageUrl;
    }   
}