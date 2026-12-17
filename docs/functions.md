<!-- markdownlint-disable MD013 -->
<!-- Long lines in the table are fine -->

# Functions

These are the functions of `scoreto`.

Function | Description
---------|------------
`are_correctly_formatted_dates` | Are all the dates correctly formatted?
`are_valid_links` | Detect if the links are valid
`are_valid_urls` | Determine if the URLs are correctly formatted.
`check_courses_table` | Check if the table is correctly formatted, will `stop` if not
`check_providers_info_file` | Check the file to provide a table with all of the providers' information
`convert_enccs_dates` | Convert an ECSS data to `YYYY-MM-DD` format
`convert_english_date_to_iso_8601` | Convert one dates written in English to the ISO 8601 `YYYY-MM-DD` format
`convert_english_dates_to_iso_8601` | Convert one or more dates written in English to the ISO 8601 `YYYY-MM-DD` format
`create_empty_courses_table` | Create an empty courses table
`create_test_courses_table` | Create a test courses table
`download_html` | Download a web page as lines of HTML text
`extract_abs_url` | Extract an absolute/full URL from a piece of text
`extract_abs_urls` | Extract an absolute/full URL from a piece of text
`extract_csc_from_date` | Extract the from date from an CSC date range
`extract_csc_from_dates` | Extract the from dates from an CSC date ranges
`extract_csc_to_date` | Extract the to date from an CSC date range
`extract_csc_to_dates` | Extract the to dates from an CSC date ranges
`extract_english_from_date` | Extract the from date from an English range
`extract_english_from_dates` | Extract the English from dates from English date ranges
`extract_english_range` | Extract an English range from a piece of text
`extract_english_ranges` | Extract the English date ranges from one or more lines of text
`extract_english_to_date` | Extract the to date from an English range
`extract_english_to_dates` | Extract the English to dates from English date ranges
`extract_hpc2n_course_names` | Extract the course names from an HPC2N courses text
`extract_hpc2n_course_urls` | Extract the URL of a course from an HPC2N courses text
`extract_hpc2n_from_dates` | Extract the from dates from an HPC2N courses text
`extract_hpc2n_to_dates` | Extract the to dates from an HPC2N courses text
`extract_infraviz_course_names` | Extract the course names from an InfraViz courses text
`extract_infraviz_course_urls` | Extract the URL of a course from an InfraViz courses text
`extract_infraviz_from_dates` | Extract the from dates from an InfraViz courses text
`extract_infraviz_to_dates` | Extract the to dates from an InfraViz courses text
`extract_lunarc_course_names` | Extract the course names from an HPC2N courses text
`extract_lunarc_course_urls` | Extract the URL of a course from an LUNARC courses text
`extract_lunarc_to_dates` | Extract the to dates from a LUNARC courses text
`extract_nsc_course_names` | Extract the course names from an NSC courses text
`extract_nsc_course_urls` | Extract the URL of a course from an NSC courses text
`extract_pdc_course_names` | Extract the course names from an PDC courses text
`extract_pdc_course_urls` | Extract the URL of a course from an PDC courses text
`extract_pdc_from_dates` | Extract the from dates from an PDC courses text
`extract_pdc_to_dates` | Extract the to dates from an PDC courses text
`extract_rel_url` | Extract a relative URL from a piece of text
`extract_rel_urls` | Extract one or more relative URL from a piece of text.
`extract_slubi_course_urls` | Extract the URL of a course from an SLUBI courses text
`extract_slubi_from_date` | Extract the from date from an SLUBI courses text
`extract_slubi_from_dates` | Extract the from dates from an SLUBI courses text
`extract_slubi_to_date` | Extract the to date from an SLUBI courses text
`extract_slubi_to_dates` | Extract the to dates from an SLUBI courses text
`get_adh_courses` | Get the AIDA Data Hub courses
`get_all_provider_logos_as_markdown` | Get the logos of all the providers as Markdown
`get_all_providers` | Get the names of all the providers of computational resources
`get_all_providers_info` | Get a table with all of the providers' information
`get_any_month_regex` | Get a regular expression that matches any month
`get_c3se_courses` | Get the C3SE courses
`get_c3se_html` | Get the C3SE courses as HTML
`get_cluster_to_center` | Get a table of all the HPC clusters and the center(s) these are connected to.
`get_code_refinery_courses` | Get the Code Refinery courses
`get_code_refinery_courses_url` | Get the URL to the Code Refinery courses page
`get_code_refinery_html` | Get the Code Refinery courses website as HTML
`get_compute` | Get a table with all of the compute resources
`get_compute_as_markdown` | Get all the compute resources, as a Markdown table
`get_courses` | Get a table with all of the future courses
`get_courses_as_markdown` | Get all the courses, as a Markdown table
`get_csc_courses` | Get the CSC courses
`get_csc_courses_url` | Get the URL to the CSC courses page
`get_csc_html` | Get the CSC courses website as HTML
`get_csc_test_courses_text` | Get a testing text for CSC courses
`get_enccs_courses` | Get the ENCCS courses
`get_enccs_courses_url` | Get the URL to the ENCCS courses page
`get_enccs_html` | Get the ENCCS courses website as HTML
`get_hpc2n_courses` | Get the HPC2N courses
`get_hpc2n_courses_url` | Get the URL to the HPC2N courses page
`get_hpc2n_html` | Get the HPC2N courses website as HTML
`get_hpc2n_test_courses_text` | Get a testing text for HPC2N courses
`get_infraviz_course_info` | Extract the course info from an InfraViz page
`get_infraviz_courses` | Get the InfraViz courses.
`get_infraviz_courses_infos` | Extract the course info from an InfraViz page
`get_infraviz_courses_url` | Get the URL to the InfraViz courses page
`get_infraviz_html` | Get the InfraViz courses website as HTML
`get_infraviz_test_courses_text` | Get a testing text for InfraViz courses
`get_last_row` | Get the last row of a table
`get_logo_path` | Get the path to the logo of a provider of computational resources
`get_logo_paths` | Get the paths to the logos of a providers of computational resources
`get_lunarc_courses` | Get the LUNARC courses
`get_lunarc_courses_url` | Get the URL to the LUNARC courses page
`get_lunarc_html` | Get the LUNARC courses website as HTML
`get_lunarc_test_courses_text` | Get a testing text for LUNARC courses
`get_mimer_courses` | Get the Mimer courses
`get_mimer_courses_url` | Get the URL to the Mimer courses page
`get_mimer_html` | Get the Mimer events website as HTML
`get_naiss_courses` | Get the NAISS courses
`get_naiss_html` | Get the HTML of the NAISS courses page.
`get_nsc_courses` | Get the NSC courses
`get_nsc_html` | Get the NSC courses as HTML
`get_nsc_test_courses_text` | Get a testing text for the NSC courses
`get_nsc_training_url` | Get the URL to the NSC courses
`get_optimal_markdown_divider` | Get the optimal divider for a Markdown table
`get_oscu_events` | Get the OSCU events
`get_oscu_events_url` | Get the URL to the OSCU events page
`get_oscu_html` | Get the OSCU events website as HTML
`get_other` | Get a table with all of the other resources
`get_other_as_markdown` | Get all the other resources, as a Markdown table
`get_other_to_center` | Get a table of all the others and the center(s) these are connected to.
`get_pdc_courses` | Get the PDC courses
`get_pdc_html` | Get the PDC courses as HTML
`get_pdc_test_courses_text` | Get a testing text for the PDC courses
`get_provider_courses_url` | Get a URL to the courses page of a provider
`get_provider_home_url` | Get a URL to the homepage of a provider
`get_provider_logo_as_markdown` | Get the logo of the provider as Markdown
`get_provider_logos_as_markdown` | Get the logo of the provider as Markdown
`get_providers_home_urls` | get the URLs to the homepages of multiple providers
`get_scoreto_path` | Get the full path of a file in the `inst/extdata` folder
`get_sll_courses` | Get the SciLifeLab courses
`get_sll_courses_url` | Get the URL to the SciLifeLab courses page
`get_sll_html` | Get the SciLifeLab courses website as HTML
`get_slubi_courses` | Get the SLUBI courses
`get_slubi_courses_url` | Get the URL to the SLUBI courses page
`get_slubi_html` | Get the SLUBI courses website as HTML
`get_storage` | Get a table with all of the storage resources
`get_storage_as_markdown` | Get all the storage resources, as a Markdown table
`get_storage_to_center` | Get a table of all the HPC storage systems and the center(s) these are connected to.
`get_test_code_refinery_html` | Get testing HTML of the Code Refinery courses website
`get_test_courses_table` | Get a table of courses, to be used in testing.
`get_test_csc_html` | Get testing HTML of the CSC courses website
`get_test_enccs_html` | Get testing HTML of the ENCCS courses website
`get_test_infraviz_html` | Get testing HTML of the InfraViz courses website
`get_test_lunarc_html` | Get testing HTML of the LUNARC courses website
`get_test_mimer_html` | Get testing HTML of the Mimer courses website
`get_test_nsc_html` | Get testing HTML of the NSC courses website
`get_test_oscu_html` | Get testing HTML of the OSCU courses website
`get_test_slubi_html` | Get testing HTML of the SLUBI courses website
`get_training_url` | Get the URL to the courses of a provider
`get_uppmax_courses` | Get the NAISS courses
`get_uppmax_html` | Get the UPPMAX courses website as HTML
`get_web_host` | Get a table with all of the web_host resources
`get_web_host_as_markdown` | Get all the web_host resources, as a Markdown table
`get_web_host_to_center` | Get a table of all the web_hosts and the center(s) these are connected to.
`is_correctly_formatted_compute_table` | Determine if the table is correctly formatted
`is_correctly_formatted_courses_table` | Determine if the table is correctly formatted
`is_correctly_formatted_date` | Is the date correctly formatted?
`is_correctly_formatted_other_table` | Determine if the table is correctly formatted
`is_correctly_formatted_storage_table` | Determine if the table is correctly formatted
`is_correctly_formatted_web_host_table` | Determine if the table is correctly formatted
`is_mermaid_line` | Is each line in a text a mermaid line?
`is_provider` | Determines if the input is the name of a provider of computational resources
`is_valid_link` | Detect if a link is valid
`is_valid_url` | Determine if the URL is correctly formatted.
`mark_file_as_computer_generated` | Mark a filename as computer generated, by adding comments to indicate this
`parse_urls` | Combine a base URL with multiple relative URLs
`save_courses_as_csv` | Save all the courses, as a CSV text
`surround_markdown_with_lintignore` | Surround Markdown text with Markdownlint ignore numbers
