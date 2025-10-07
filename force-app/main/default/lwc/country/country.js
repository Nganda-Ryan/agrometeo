import { LightningElement, track, wire } from 'lwc';
import getCountries from '@salesforce/apex/WeatherDataService.getCountries';
import COUNTRY_LBL from '@salesforce/label/c.lbl_country'
import PH_COUNTRY_LBL from '@salesforce/label/c.lbl_pl_country'

export default class Country extends LightningElement {

    @track
    selectedCountryId = '';

    country_lbl = COUNTRY_LBL;
    ph_country = PH_COUNTRY_LBL;
    
    //for combobox values
    @track
    searchOptions;

    //when loading
    @wire(getCountries)
    countries({ data, error }){
        if(data) {
            if(data){
                this.searchOptions = data.map(country => {
                    return { label: country.Name, value: country.Id };
                });
            } else if(error){
                this.searchOptions = undefined;
                console.log(error);
            }
        }
    }

    //when value will change in combobox
    handleSearchOptionChange(event){
        this.selectedCountryId = event.detail.value;
        const searchEvent = new CustomEvent('countrysearch', {
            detail: {
                countryId: this.selectedCountryId
            }
        });
        this.dispatchEvent(searchEvent);
    }

}