import { LightningElement, track, api, wire } from 'lwc';
import getRegions from '@salesforce/apex/WeatherDataService.getRegions';
import REGION_LBL from '@salesforce/label/c.lbl_regions';
import PH_REGION_LBL from '@salesforce/label/c.lbl_pl_region';

export default class Region extends LightningElement {
    //use in custom event
    selectedRegionId = '';

    region_lbl = REGION_LBL;
    ph_region = PH_REGION_LBL;

    //fill combobox values
    @track
    searchOptions;

    
    set countryId(value){
        //console.log('REGION :: received countryId -> ' + value);

        getRegions({ countryId : value })
        .then((result) => {
            this.searchOptions = result.map(region => {
                return { label: region.Name, value: region.Id };
            });
        })
        .catch((error) => {
            console.log('FILTER ERROR :: ' + JSON.stringify(error));
        });

        this.dispatch(undefined);
    }

    @api get countryId(){
        return this.countryId;
    }

    handleSearchOptionChange(event) {
        this.selectedRegionId = event.detail.value; 
        this.dispatch(this.selectedRegionId);
    }

    dispatch(id){
        const searchEvent = new CustomEvent('regionsearch', { 
            detail: {
                regionId: id
            }
        });
        this.dispatchEvent(searchEvent);
    }
}