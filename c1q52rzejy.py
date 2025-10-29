#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a list of URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage, or an error message if unsuccessful
    """
    try:
        # Add proper headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        if title_tag:
            title = title_tag.get_text().strip()
        else:
            title = "No title found"
            
        return title
    
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): A list of URLs to scrape
        
    Returns:
        list: A list of tuples containing (url, title)
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        
        # Be respectful and add a small delay between requests
        if i < len(urls) - 1:  # Don't sleep after the last request
            time.sleep(1)
    
    return results


def save_results_to_csv(results, filename="scraped_titles.csv"):
    """
    Save the scraping results to a CSV file.
    
    Args:
        results (list): List of tuples containing (url, title)
        filename (str): Name of the CSV file to save results
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['URL', 'Title'])  # Header row
        
        for url, title in results:
            writer.writerow([url, title])
    
    print(f"Results saved to {filename}")


def main():
    # Example URLs to scrape - replace with your own URLs
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt",  # This will likely have no title
        "https://jsonplaceholder.typicode.com/",  # Test API site
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls_to_scrape)
    
    print("\nScraping completed. Results:")
    print("-" * 80)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 80)
    
    # Save results to CSV
    save_results_to_csv(results)
    
    # Also save to a text file for easy reading
    with open("scraped_titles.txt", "w", encoding='utf-8') as f:
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 80 + "\n")
    
    print("Results also saved to scraped_titles.txt")


if __name__ == "__main__":
    main()