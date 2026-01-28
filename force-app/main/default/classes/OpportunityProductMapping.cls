public  class OpportunityProductMapping {
    public static void  oppProductMapping(List<Opportunity> oppList) {
        String selectedType;
        Date closeDate;
        System.debug('oppList'+oppList);

        // system.debug('this is from vscode');
        // system.debug('this is from vscode 2');
        // system.debug('this is from developer console');
        
        List<Opportunity_Product_Mapping__mdt> metaList = [select Product_Name__c, End_Date__c, Start_Date__c, Type__c, Active__c, Description__c, Price__c from Opportunity_Product_Mapping__mdt];
        
        for(Opportunity_Product_Mapping__mdt m: metaList){
            system.debug('metalist =====>>> '+m);
        }
        
        for(Opportunity o: oppList){
            system.debug('type from opplist ====>>>>> ' +o.Type);
            selectedType = o.Type;
            closedate = o.CloseDate;
            system.debug('selectedType ===>>>>> ' +selectedType);
            system.debug('closedate ====>>> '+closedate);
           // Map<String, List<Opportunity_Product_Mapping__mdt>> typeMap = new Map<String, List<Opportunity_Product_Mapping__mdt>>();
        }
        
        Map<String, List<Opportunity_Product_Mapping__mdt>> typeMap = new Map<String, List<Opportunity_Product_Mapping__mdt>>();
        Set<String> productNames = new Set<String>();
        
         for(Opportunity_Product_Mapping__mdt meta: metaList){
             productNames.add(meta.Product_Name__c);
            if(!typeMap.containsKey(selectedType)){
                typeMap.put(selectedType, new List<Opportunity_Product_Mapping__mdt>());
            }
            
             system.debug('meta.Active__c ===>>>> '+meta.Active__c);
            if (meta.Active__c && selectedType == meta.Type__c && closeDate > meta.Start_Date__c && closeDate <= meta.End_Date__c) {
                    typeMap.get(selectedType).add(meta);
                }
        }
        
        system.debug('typeMap ====>>>>> ' +typeMap);
        
        system.debug('product names =====>>>>>  '+productNames);
        Map<String, PricebookEntry> pricebookMap = new Map<String, PricebookEntry>();

        for (PricebookEntry pbe : [
            SELECT Id, Product2.Name
            FROM PricebookEntry
            WHERE Product2.Name IN :productNames
            AND IsActive = true
        ]) {
            pricebookMap.put(pbe.Product2.Name, pbe);
        }

		System.debug('pricebookMap ===> ' + pricebookMap);


		
			 List<OpportunityLineItem> oliList = new List<OpportunityLineItem>();
        for (Opportunity opp : oppList) {

            if (opp.Type == null || opp.CloseDate == null) continue;

            if (typeMap.containsKey(opp.Type)) {
                for (Opportunity_Product_Mapping__mdt mdt : typeMap.get(opp.Type)) {

                    if (mdt.Start_Date__c <= opp.CloseDate && mdt.End_Date__c >= opp.CloseDate && pricebookMap.containsKey(mdt.Product_Name__c)) {
                        
                        OpportunityLineItem oli = new OpportunityLineItem();
                        oli.OpportunityId = opp.Id;
                        oli.PricebookEntryId = pricebookMap.get(mdt.Product_Name__c).Id;
                        oli.Quantity = 1;
                        oli.UnitPrice = mdt.Price__c;

                        oliList.add(oli);
                    }
                }
            }
        }
        
        System.debug('oliList:'+oliList); //

        if (!oliList.isEmpty()) {
            insert oliList;
        }

        
       
        /*
        
*/
        
        //if(metaList.Type__c == oppList.type)
        
       /* 
        Map<String, List<Opportunity_Product_Mapping__mdt>> typeMap = new Map<String, List<Opportunity_Product_Mapping__mdt>>();
        
        for(Opportunity_Product_Mapping__mdt meta: metaList){
            if(!typeMap.containsKey(oppList.Type)){
                typeMap.put(oppList.Type, new List<Opportunity_Product_Mapping__mdt>());
            }
            
            typeMap.get(oppList.Type).add(meta);
        }
        
     //  system.debug('typeMap ===>>>>> ' +typeMap);
        
        for(String typekey: typeMap.keySet()){
            system.debug('typekey ==>>> '+typekey);
            
            List<Opportunity_Product_Mapping__mdt> ML = typeMap.get(typekey);
            
            for(Opportunity_Product_Mapping__mdt m: ML){
                System.debug('Metadata record => ' + m);
            }
            
        }
        
        
      */


    }
}