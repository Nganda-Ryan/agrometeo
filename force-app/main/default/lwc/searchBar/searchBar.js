import { LightningElement } from 'lwc';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader';

export default class searchBar extends LightningElement {
    searchKey = '';
    value = '';
    label1 = 'true';
    label2 = 'false';
    delayTimeout;

    handleRadioChange(event) {
        console.log(event.target);
    }

    handleSearch(event){
        window.clearTimeout(this.delayTimeout);
		const searchTerm = event.target.value;
		console.log(searchTerm);
        this.delayTimeout = setTimeout(() => {
			this.searchTerm = searchTerm;
            console.log(searchTerm);
		}, 500);
    }







   
}