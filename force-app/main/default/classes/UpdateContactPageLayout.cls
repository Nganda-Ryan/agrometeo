public class UpdateContactPageLayout {
    public static Metadata.Layout addLayoutItem (){
        //Recupération du layout
        List<Metadata.Metadata> layouts = Metadata.Operations.retrieve(Metadata.MetadataType.Layout, new List<String> {'Contact-Contact Layout'});
        Metadata.Layout layoutMd = (Metadata.Layout) layouts.get(0);
        
        //Récupération de la section du layout
        Metadata.LayoutSection contactLayoutSection  = null;
        List<Metadata.LayoutSection> layoutSections = layoutMd.layoutSections;
        for (Metadata.LayoutSection section : layoutSections) {
        System.debug('SECTION :: ' + section.label);
            if (section.label == ' Additional Information') {
                contactLayoutSection = section;
                break;
            }
        }
        
        // Reécuparation de la colone de la section
        List<Metadata.LayoutColumn> layoutColumns = contactLayoutSection.layoutColumns;
        // Récupération des items de la colone
        List<Metadata.LayoutItem> contactLayoutItems  = layoutColumns.get(0).layoutItems;
        
        //Cration d'un nouvel item
        Metadata.LayoutItem newField  = new Metadata.LayoutItem();
        newField.behavior = Metadata.UiBehavior.Edit;
        newField.field = 'AMAPI__Apex_MD_API_sample_field__c';
        contactLayoutItems.add(newField);
        
        return layoutMd;
    }	
}