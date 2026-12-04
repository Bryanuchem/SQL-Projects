"""Download and normalize the UCI Online Retail workbook."""
import csv
from io import BytesIO
from pathlib import Path
from urllib.request import urlopen
from zipfile import ZipFile

from openpyxl import load_workbook

SOURCE = 'https://archive.ics.uci.edu/static/public/352/online+retail.zip'


def main():
    data_dir = Path(__file__).resolve().parent / 'data'
    data_dir.mkdir(exist_ok=True)
    output = data_dir / 'online-retail.csv'
    with urlopen(SOURCE, timeout=90) as response, ZipFile(BytesIO(response.read())) as archive:
        workbook = load_workbook(BytesIO(archive.read('Online Retail.xlsx')), read_only=True)
    try:
        rows = workbook.active.values
        expected = ('InvoiceNo', 'StockCode', 'Description', 'Quantity',
                    'InvoiceDate', 'UnitPrice', 'CustomerID', 'Country')
        if next(rows) != expected:
            raise ValueError('Unexpected Online Retail workbook columns')
        temporary = output.with_suffix('.tmp')
        with temporary.open('w', newline='', encoding='utf-8') as handle:
            writer = csv.writer(handle)
            writer.writerow(('invoice_no', 'quantity', 'invoice_date', 'unit_price',
                             'customer_id', 'country'))
            for invoice, _, _, quantity, date, price, customer, country in rows:
                writer.writerow((invoice, quantity, date, price, customer, country))
        temporary.replace(output)
    finally:
        workbook.close()


if __name__ == '__main__':
    main()
