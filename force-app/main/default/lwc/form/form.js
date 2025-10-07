import { LightningElement, track } from 'lwc';
import ICONS from '@salesforce/contentAssetUrl/icons';

export default class Form extends LightningElement {
    email_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#email';
    phone_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#phone_portrait';
    fixe_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#call';


    @track
    email_checker = true;
    email_value = null;

    @track
    num_checker = true;

    phone_value = null;
    fixe_value = null;

    handleClick(event){
        let mail = this.template.querySelector(".mail");
        let phone = this.template.querySelector(".phone");
        let fixe = this.template.querySelector(".fixe");
        
        if(mail.value.length == 0) {
            this.email_checker = false;
        }else {
            this.email_checker = true;
            this.email_value = mail.value;
        }

        if(phone.value.length == 0 && fixe.value.length == 0) {
            this.phone_value = null;
            this.fixe_value = null;
            this.num_checker = false;
        }else if(phone.value.length > 0 && fixe.value.length == 0){
            this.phone_value = phone.value;
            this.num_checker = true;
        }else if(fixe.value.length > 0 && phone.value.length == 0){
            this.fixe_value = fixe.value;
            this.num_checker = true;
        }
    }

}