import { LightningElement, track, wire } from 'lwc';
import CITYMC from '@salesforce/messageChannel/SelectedCityMessageChannel__c';
import SPIMC from '@salesforce/messageChannel/SpinnerMessageChannel__c';
import { publish, subscribe, MessageContext,APPLICATION_SCOPE } from 'lightning/messageService';
import getCity from '@salesforce/apex/WeatherDataService.getCity';
import SELECT_A_CITY_LBL from '@salesforce/label/c.lbl_select_a_city';

export default class Card extends LightningElement {
    subscription = null;
    recordId;

    @wire(MessageContext)
    messageContext;

    select_lbl = SELECT_A_CITY_LBL;

    @track
    cityData;    


    subscribeMC() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                CITYMC,
                (message) => this.handleMessage(message),
                { scope: APPLICATION_SCOPE }
            );
        }
    }
    // Calls subscribeMC()
    connectedCallback() {
        this.subscribeMC();
    }

    handleMessage(message){
        
        getCity({ cityId : message.recordId })
        .then((result) => {
            let rawData = JSON.parse(result);
            let time = rawData.NL_Observation_Time__c.split(":");
            time = time[0] + ':' + time[1];
            rawData.NL_Observation_Time__c = time;

            this.cityData = rawData;
            console.log('send');
            publish(this.messageContext, SPIMC, {recordId: message.recordId,run: false});
        })
        .catch((error) => {
            console.log('CARD ERROR :: ' + JSON.stringify(error));
        });
    }
}