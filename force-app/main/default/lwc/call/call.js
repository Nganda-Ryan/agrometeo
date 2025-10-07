import { LightningElement, track } from 'lwc';
import ICONS from '@salesforce/contentAssetUrl/icons';

export default class Call extends LightningElement {
    email_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#email';
    phone_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#phone_portrait';
    fixe_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#call';

    error_input = "slds-form-element slds-has-error input-container";
    normal_input = "slds-form-element input-container";

    @track
    phonecheck;

    @track
    emptyChecker = false;

    handleClick(event){

        console.log("zazazaza");
        let test = this.template.querySelector(".test");
        console.log(test);



        let email = this.template.querySelector(".email");
        let phone = this.template.querySelector(".phone");
        let fixe = this.template.querySelector(".fixe");
    }



    handleFilesChange(event) {
        console.log(event.target);
    }
    
    
    
    /** ERROR DISPLAY MANAGER **/
    handleFocusOut(event){
        let email = this.template.querySelector(".email");
        let phone = this.template.querySelector(".phone");
        let fixe = this.template.querySelector(".fixe");

        console.log(event.target.id)
        if(event.target.id.includes("mail") && event.target.value.length == 0){
            event.target.parentNode.parentNode.className = this.error_input;
            event.target.parentNode.parentNode.childNodes[1].className = "visible-error";
        }else if(event.target.id.includes("mail") && event.target.value.length > 0){
            event.target.parentNode.parentNode.className = this.normal_input;
            event.target.parentNode.parentNode.childNodes[1].className = "hide-error";
        }

        if(event.target.id.includes("phone") && fixe.value.length == 0 && event.target.value.length == 0){
            event.target.parentNode.parentNode.className = this.error_input;
            event.target.parentNode.parentNode.childNodes[1].className = "visible-error";
        }else if(event.target.id.includes("phone") && (fixe.value.length == 0 || event.target.value.length > 0)){
            event.target.parentNode.parentNode.className = this.normal_input;
            fixe.parentNode.parentNode.className = this.normal_input;
            event.target.parentNode.parentNode.childNodes[1].className = "hide-error";
        }

        if(event.target.id.includes("fixe") && event.target.value.length == 0 && phone.value.length == 0){
            event.target.parentNode.parentNode.className = this.error_input;
            phone.parentNode.parentNode.childNodes[1].className = "visible-error";
        }else if(event.target.id.includes("fixe") && (event.target.value.length > 0 || phone.value.length == 0)){
            event.target.parentNode.parentNode.className = this.normal_input;
            phone.parentNode.parentNode.className = this.normal_input;
            event.target.parentNode.parentNode.childNodes[1].className = "hide-error";
        }
       
    }

    
}