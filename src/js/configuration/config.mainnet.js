const nodeUrl = 'https://nodes.aintcoin.org/';

export default {
    networkId: 'mainnet',
    displayName: 'Mainnet',
    // Node API paths are appended to the base url, hence the trailing slash has to be trimmed
    apiBaseUrl: nodeUrl.replace(/\/+$/, ''),
    useCustomRequestConfig: true,
    dataServicesBaseUrl: 'https://api.wavesplatform.com/v0',
    spamListUrl: 'https://raw.githubusercontent.com/wavesplatform/waves-community/master/Scam%20tokens%20according%20to%20the%20opinion%20of%20Waves%20Community.csv',
    nodes: [{url: nodeUrl, maintainer: 'Aint Chain'}],
    dappsUrl: 'https://raw.githubusercontent.com/wavesplatform/waves-client-config/dapp-names/official_waves_dapps.json'
};
