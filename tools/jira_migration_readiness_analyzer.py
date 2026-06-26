import json

if __name__ == '__main__':
    readiness = {
        'projects': [],
        'users': [],
        'workflows': [],
        'apps': []
    }
    with open('reports/jira_readiness_report.json', 'w', encoding='utf-8') as f:
        json.dump(readiness, f, indent=2)
    print('Generated empty Jira readiness report placeholder')
