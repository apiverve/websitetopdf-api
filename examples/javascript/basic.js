/**
 * Website to PDF API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Website to PDF API.
 * API Documentation: https://docs.apiverve.com/ref/websitetopdf
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/websitetopdf';

/**
 * Make a POST request to the Website to PDF API
 */
async function callWebsitetoPDFAPI() {
  try {
    // Request body
    const requestBody &#x3D; {
    &quot;marginTop&quot;: 0.4,
    &quot;marginBottom&quot;: 0.4,
    &quot;marginLeft&quot;: 0.4,
    &quot;marginRight&quot;: 0.4,
    &quot;landscape&quot;: false,
    &quot;url&quot;: &quot;https://example.com&quot;
};

    const response = await fetch(API_URL, {
      method: 'POST',
      headers: {
        'x-api-key': API_KEY,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify(requestBody)
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callWebsitetoPDFAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
