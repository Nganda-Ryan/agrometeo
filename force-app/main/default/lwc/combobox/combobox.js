import { LightningElement, api } from 'lwc';
import ICONS from '@salesforce/contentAssetUrl/icons';

export default class Combobox extends LightningElement {
    
    down_icon = ICONS + 'pathinarchive=utility-sprite/svg/symbols.svg#down';
    
    @api
    sample_data = [
                {id: '1',label: 'Cameroun'},
                {id: '2',label: 'France'},
                {id: '3',label: 'Canada'},
                {id: '4',label: 'Inde'}
    ];
    

    //Input
    handleClick(e){
        console.log('handleClick');
        /**** ANIMATION EFFECT  ****/
            let input_wrapper = this.template.querySelector(".input_wrapper");
            if(input_wrapper.classList.contains('slds-is-open')){
                input_wrapper.classList.remove('slds-is-open');
            }else{
                input_wrapper.classList.add('slds-is-open');
            }
        /**** END ANIMATION EFFECT  ****/
    }




    handleFocusOut(e){
        console.log('handleFocusOut');
        /**** ANIMATION EFFECT  ****/
            const timer =  setTimeout(() => {
                let input_wrapper = this.template.querySelector(".input_wrapper");
                input_wrapper.classList.remove('slds-is-open');
            }, 150);
        /**** END ANIMATION EFFECT  ****/
    }



    //Listn element
    handleValueClick(e){
        console.log('handleValueClick');
        /**** ANIMATION EFFECT  ****/
            let input = this.template.querySelector(".cinput_element");
            let input_wrapper = this.template.querySelector(".input_wrapper");
            input.value = e.target.textContent;
            input_wrapper.classList.remove('slds-is-open');
        /**** END ANIMATION EFFECT  ****/

    }
    
}