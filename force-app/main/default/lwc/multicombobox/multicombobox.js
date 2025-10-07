import { LightningElement, track } from 'lwc';
import getAccounts from '@salesforce/apex/ComboboxController.getAccounts';

export default class Multicombobox extends LightningElement {
    @track
    datas = [
        { label: 'Account', value: 'Account', tick: false },
        { label: 'Reports', value: 'Reports', tick: false },
        { label: 'Contacts', value: 'Contacts', tick: false },
        { label: 'Files', value: 'Files', tick: true },
        { label: 'Group', value: 'Group', tick: false },
        { label: 'Lead', value: 'Lead', tick: false },
        { label: 'Note', value: 'Note', tick: false },
    ]

    
    get selected(){
        return this.datas.filter(item => item.tick == true).length;
    }

    connectedCallback(){

        // document.addEventListener('click', (e) => {
        //     if(e.currentTarget == document && e.currentTarget != this.template.querySelector('.container')){
        //         container.classList.remove('slds-is-open');
        //     }else{
        //         console.log('NOT DOCUMENT')
        //     }
        // })
    }

    handleClick(e){
        const container = this.template.querySelector('.container');
        const clickedElement = e.target; //element that triggered the event
        const selected = this.template.querySelector('.selected');
        if(container.classList.contains('slds-is-open')){
            if(clickedElement == selected){
                container.classList.remove('slds-is-open');
            }
        }else {
            container.classList.add('slds-is-open');
        }
        
    }

    handleSelected(e){
        const arrow = e.currentTarget.querySelector('.arrow');
        const value = e.currentTarget.querySelector('.value');
        

        if(arrow.classList.contains('slds-hidden')){
            arrow.classList.remove('slds-hidden');
            this.updateData(value.textContent);
        }else{
            arrow.classList.add('slds-hidden');
            this.updateData(value.textContent);
        }
        
        console.log('datas :: ', JSON.stringify(this.datas));
    }

    updateData(value){
        return this.datas = this.datas.map(item => {
            if(item.label == value){
                item.tick = !item.tick;
            }
            return item;
        })
    }
}