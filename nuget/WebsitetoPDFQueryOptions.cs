using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.WebsitetoPDF
{
    /// <summary>
    /// Query options for the Website to PDF API
    /// </summary>
    public class WebsitetoPDFQueryOptions
    {
        /// <summary>
        /// The URL of the website to convert to PDF; without a scheme, https:// is assumed
        /// </summary>
        [JsonProperty("url")]
        public string Url { get; set; }

        /// <summary>
        /// The top margin of the PDF in inches from 0 to 4 (e.g., 0.4)
        /// </summary>
        [JsonProperty("marginTop")]
        public double? MarginTop { get; set; }

        /// <summary>
        /// The right margin of the PDF in inches from 0 to 4 (e.g., 0.4)
        /// </summary>
        [JsonProperty("marginRight")]
        public double? MarginRight { get; set; }

        /// <summary>
        /// The bottom margin of the PDF in inches from 0 to 4 (e.g., 0.4)
        /// </summary>
        [JsonProperty("marginBottom")]
        public double? MarginBottom { get; set; }

        /// <summary>
        /// The left margin of the PDF in inches from 0 to 4 (e.g., 0.4)
        /// </summary>
        [JsonProperty("marginLeft")]
        public double? MarginLeft { get; set; }

        /// <summary>
        /// Set to true for landscape orientation
        /// </summary>
        [JsonProperty("landscape")]
        public bool? Landscape { get; set; }

        /// <summary>
        /// Paper size
        /// </summary>
        [JsonProperty("format")]
        public string Format { get; set; }

        /// <summary>
        /// Print background colors and images; set false for an ink-saving document
        /// </summary>
        [JsonProperty("printBackground")]
        public bool? PrintBackground { get; set; }
    }
}
