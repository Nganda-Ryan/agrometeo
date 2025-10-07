import { LightningElement } from 'lwc';

export default class Telegram extends LightningElement {


    handleInputChange(e){
        console.log(e.target.value);
    }

    handleAreaChange(e){
        console.log(e.target.value);
    }
}