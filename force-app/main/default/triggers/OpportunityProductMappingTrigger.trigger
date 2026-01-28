/*trigger OpportunityProductMappingTrigger on Opportunity (after insert) {
    if(trigger.isInsert && trigger.isAfter){
        OpportunityProductMapping.oppProductMapping(trigger.new);
    }

} */



trigger OpportunityProductMappingTrigger on Opportunity (after insert) {
    if(trigger.isInsert){
        if(trigger.isAfter){
            //OpportunityTriggerHelper.checkAmount(trigger.new);
            OpportunityProductMapping.oppProductMapping(trigger.new);
        }
    }
}