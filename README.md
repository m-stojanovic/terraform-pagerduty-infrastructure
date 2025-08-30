PagerDuty Configuration Management

This repository contains Terraform configurations to manage PagerDuty resources such as users, services, escalation policies, and schedules. These configurations are designed to automate the setup of operational responses and on-call schedules to enhance our incident response capabilities.

Overview

The Terraform scripts in this repository automate the following:

	•	Users: Creation of PagerDuty users who are part of the incident response team.
	•	Services: Configuration of services that define the primary operational aspects of our infrastructure monitoring.
	•	Escalation Policies: Setup of escalation rules that determine how incidents are escalated between team members.
	•	Schedules: Definition of on-call schedules to ensure that team members are available to respond to incidents based on a predefined rotation.

Prerequisites

	•	Terraform installed (v1.6.5 or higher recommended)
	•	Access to a PagerDuty account with administrative privileges
