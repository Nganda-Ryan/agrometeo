import { LightningElement } from 'lwc';
import ICONE from '@salesforce/resourceUrl/icone';
import IMAGE from '@salesforce/resourceUrl/image';

export default class Icone extends LightningElement {
    icone = ICONE;// + '/images/einstein.png';
    image = IMAGE;
}