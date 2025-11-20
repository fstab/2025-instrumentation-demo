import {StrictMode} from 'react';
import {createRoot} from 'react-dom/client';

// The id="root" is from the index.html file
const rootElement = document.getElementById('root');
const root = createRoot(rootElement);

const myelement = <h1><u>These are the details of the myelement const</u></h1>;

const restEndpoint = "http://localhost:8080/grots";

const callRestApi = async () => {
    const response = await fetch(restEndpoint);
    const jsonResponse = await response.json();
    console.log(jsonResponse);
};

callRestApi();

root.render(myelement);
