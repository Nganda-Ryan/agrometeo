import { LightningElement, wire, track } from 'lwc';
import getCity from '@salesforce/apex/WeatherDataService.getCity';
import CITYMC from '@salesforce/messageChannel/SelectedCityMessageChannel__c';
import SPIMC from '@salesforce/messageChannel/SpinnerMessageChannel__c';
import { publish, MessageContext, subscribe, APPLICATION_SCOPE } from 'lightning/messageService';
import FILTER_TITLE from '@salesforce/label/c.lbl_title';
import BTN_SEARCH from '@salesforce/label/c.lbl_search_btn';

export default class Filter extends LightningElement {

    @track
    selectedCountryId = undefined;
    @track
    selectedRegionId = undefined;
    @track
    selectedCityId = undefined;
    subscription = null;
    @track
    run = false;
    filter_title = FILTER_TITLE;
    search_btn = BTN_SEARCH;
    @track
    btn_status = true;
    
      // wired message context 
    @wire(MessageContext)
    messageContext;


    handleCountrySearch(event){
        this.selectedCountryId = event.detail.countryId;
        this.btn_status = true;
    }

    handleRegionSearch(event) {
        this.selectedRegionId = event.detail.regionId;
        this.btn_status = true;
    }

    handleCitySearch(event){
        this.selectedCityId = event.detail.cityId;
        this.btn_status = event.detail.cityId == undefined ? true : false;
    }

    handleClick(event){
        this.run = true;
        const payload = {
            recordId: this.selectedCityId,
            run: true
        };
        publish(this.messageContext, CITYMC, payload);
    }

    subscribeMC() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                SPIMC,
                (message) => this.handleMessage(message),
                { scope: APPLICATION_SCOPE }
            );
        }
    }

    handleMessage(message){
        console.log('recieved')
        this.run = message.run;
        console.log(this.run);
        return;
    }

    connectedCallback(){
        this.subscribeMC();
        if(this.selectedCityId == undefined){
            console.log('city est vide');
        }else{
            console.log('city est plein');
            this.btn_status = false;
        }
    }
}