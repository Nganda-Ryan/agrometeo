import { LightningElement, track, api, wire } from 'lwc';
import getCities from '@salesforce/apex/WeatherDataService.getCities';
import CITY_LBL from '@salesforce/label/c.lbl_cities';
import PH_CITY_LBL from '@salesforce/label/c.lbl_pl_city';

export default class City extends LightningElement {
    //use in custom event
    selectedCityId = '';

    @track
    searchOptions;
 
    city_lbl = CITY_LBL;
    ph_city = PH_CITY_LBL;
    set regionId(value){
        // console.log('CITY :: received regionId -> ' + value);
        getCities({ regionId : value })
        .then((result) => {
            this.searchOptions = result.map(city => {
                return { label: city.Name, value: city.Id };
            });
        })
        .catch((error) => {
            console.log('FILTER ERROR :: ' + JSON.stringify(error));
        });

        this.dispatch(undefined);
    }

    @api get regionId(){
        return this.regionId;
    }

    handleSearchOptionChange(event){
        this.selectedCityId = event.detail.value;
        this.dispatch(this.selectedCityId);
    }

    dispatch(id){
        const searchEvent = new CustomEvent('citysearch', {
            detail: {
                cityId: id
            }
        })
        this.dispatchEvent(searchEvent);
    }
}