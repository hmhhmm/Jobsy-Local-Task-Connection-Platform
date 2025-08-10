# Jobsy User Flow Documentation

This document outlines the complete user flows for both Users (task posters) and Workers (task doers) in the Jobsy community task marketplace.

## User Flow Overview

### User (Task Poster) Flow
1. **Registration/Login** → Profile setup
2. **Post Task** → Fill details, set budget, location
3. **Browse Workers** → Filter by skills, ratings, proximity
4. **Chat with Workers** → Discuss requirements
5. **Hire Worker** → Make payment (escrow)
6. **Track Progress** → Monitor task completion
7. **Release Payment** → After satisfactory completion
8. **Rate & Review** → Provide feedback

### Worker Flow
1. **Registration/Login** → Profile setup with skills
2. **Browse Tasks** → Filter by category, pay, location
3. **Apply for Tasks** → Send proposals
4. **Chat with Users** → Discuss requirements
5. **Accept Task** → Confirm assignment
6. **Complete Task** → Update status
7. **Receive Payment** → After user approval
8. **Get Rated** → Receive feedback

## Detailed User Flows

### 1. User Registration & Onboarding

```mermaid
graph TD
    A[User Opens App] --> B[Splash Screen]
    B --> C[Onboarding Screen]
    C --> D[User Type Selection]
    D --> E[Register as User]
    E --> F[Fill Registration Form]
    F --> G[Email Verification]
    G --> H[Profile Setup]
    H --> I[Location Permission]
    I --> J[User Home Screen]
    
    F --> F1[Name]
    F --> F2[Email]
    F --> F3[Password]
    F --> F4[Phone Number]
    F --> F5[Preferred Language]
    
    H --> H1[Profile Photo]
    H --> H2[Address]
    H --> H3[Payment Method]
```

### 2. Worker Registration & Onboarding

```mermaid
graph TD
    A[User Opens App] --> B[Splash Screen]
    B --> C[Onboarding Screen]
    C --> D[User Type Selection]
    D --> E[Register as Worker]
    E --> F[Fill Registration Form]
    F --> G[Email Verification]
    G --> H[Worker Profile Setup]
    H --> I[Skills & Certifications]
    I --> J[Background Check]
    J --> K[Worker Home Screen]
    
    F --> F1[Name]
    F --> F2[Email]
    F --> F3[Password]
    F --> F4[Phone Number]
    F --> F5[Preferred Language]
    
    H --> H1[Profile Photo]
    H --> H2[Bio]
    H --> H3[Hourly Rate]
    H --> H4[Address]
    
    I --> I1[Select Skills]
    I --> I2[Upload Certifications]
    I --> I3[Experience Level]
```

### 3. User Task Posting Flow

```mermaid
graph TD
    A[User Home Screen] --> B[Tap Post Task]
    B --> C[Task Details Form]
    C --> D[Category Selection]
    D --> E[Task Description]
    E --> F[Budget Setting]
    F --> G[Location Selection]
    G --> H[Schedule Setting]
    H --> I[Required Skills]
    I --> J[Upload Images]
    J --> K[Review & Post]
    K --> L[Task Published]
    L --> M[Wait for Applications]
    
    D --> D1[Cleaning]
    D --> D2[Gardening]
    D --> D3[Handyman]
    D --> D4[Moving]
    D --> D5[Pet Care]
    D --> D6[Tutoring]
    D --> D7[Technology]
    D --> D8[Beauty]
    
    F --> F1[Fixed Price]
    F --> F2[Hourly Rate]
    F --> F3[Negotiable]
    
    H --> H1[One-time]
    H --> H2[Recurring]
    H --> H3[Urgent]
```

### 4. Worker Task Browsing Flow

```mermaid
graph TD
    A[Worker Home Screen] --> B[Browse Tasks]
    B --> C[Apply Filters]
    C --> D[View Task List]
    D --> E[Select Task]
    E --> F[View Task Details]
    F --> G[Check Requirements]
    G --> H[Apply for Task]
    H --> I[Send Proposal]
    I --> J[Wait for Response]
    J --> K[Chat with User]
    K --> L[Get Hired]
    
    C --> C1[Category Filter]
    C --> C2[Location Filter]
    C --> C3[Budget Filter]
    C --> C4[Skills Filter]
    C --> C5[Rating Filter]
    
    I --> I1[Proposed Rate]
    I --> I2[Estimated Time]
    I --> I3[Proposal Message]
    I --> I4[Portfolio Samples]
```

### 5. Chat & Communication Flow

```mermaid
graph TD
    A[User/Worker] --> B[Open Chat]
    B --> C[View Messages]
    C --> D[Send Message]
    D --> E[Real-time Delivery]
    E --> F[Read Receipt]
    F --> G[Reply]
    G --> H[Continue Conversation]
    
    B --> B1[Task-related Chat]
    B --> B2[General Support]
    
    D --> D1[Text Message]
    D --> D2[Image]
    D --> D3[File]
    D --> D4[Location]
    
    H --> H1[Discuss Details]
    H --> H2[Negotiate Terms]
    H --> H3[Schedule Meeting]
    H --> H4[Share Updates]
```

### 6. Payment & Escrow Flow

```mermaid
graph TD
    A[User Hires Worker] --> B[Payment Method Selection]
    B --> C[Enter Payment Details]
    C --> D[Payment Processing]
    D --> E[Escrow Hold]
    E --> F[Worker Notified]
    F --> G[Task Execution]
    G --> H[Task Completion]
    H --> I[User Review]
    I --> J[Payment Release]
    J --> K[Worker Receives Payment]
    
    B --> B1[Credit Card]
    B --> B2[GrabPay]
    B --> B3[DuitNow]
    B --> B4[FPX]
    B --> B5[Bank Transfer]
    
    I --> I1[Approve & Release]
    I --> I2[Request Changes]
    I --> I3[Dispute Payment]
    
    I2 --> I2A[Worker Updates]
    I2A --> I
    
    I3 --> I3A[Mediation Process]
    I3A --> I3B[Resolution]
    I3B --> J
```

### 7. Task Management Flow

```mermaid
graph TD
    A[Task Created] --> B[Open Status]
    B --> C[Worker Applications]
    C --> D[User Reviews Applications]
    D --> E[User Selects Worker]
    E --> F[Assigned Status]
    F --> G[Worker Accepts]
    G --> H[In Progress Status]
    H --> I[Task Execution]
    I --> J[Worker Updates Progress]
    J --> K[Task Completed]
    K --> L[User Confirms]
    L --> M[Payment Released]
    M --> N[Review & Rating]
    
    D --> D1[View Worker Profiles]
    D --> D2[Check Ratings]
    D --> D3[Review Proposals]
    D --> D4[Chat with Workers]
    
    J --> J1[Photo Updates]
    J --> J2[Status Updates]
    J --> J3[Time Tracking]
    J --> J4[Issue Reporting]
```

### 8. Review & Rating Flow

```mermaid
graph TD
    A[Task Completed] --> B[Payment Released]
    B --> C[Review Prompt]
    C --> D[User Rates Worker]
    D --> E[Worker Rates User]
    E --> F[Review Published]
    F --> G[Update Profiles]
    
    D --> D1[Overall Rating]
    D --> D2[Communication]
    D --> D3[Quality]
    D --> D4[Timeliness]
    D --> D5[Value for Money]
    D --> D6[Written Review]
    
    E --> E1[Overall Rating]
    E --> E2[Communication]
    E --> E3[Fairness]
    E --> E4[Written Review]
    
    G --> G1[Update Average Rating]
    G --> G2[Update Review Count]
    G --> G3[Update Profile Stats]
```

### 9. Dispute Resolution Flow

```mermaid
graph TD
    A[Issue Arises] --> B[Report Problem]
    B --> C[Select Issue Type]
    C --> D[Provide Details]
    D --> E[Submit Evidence]
    E --> F[Mediation Process]
    F --> G[Resolution Options]
    G --> H[Agreement Reached]
    H --> I[Execute Resolution]
    
    C --> C1[Task Not Completed]
    C --> C2[Poor Quality]
    C --> C3[Worker No Show]
    C --> C4[Payment Issues]
    C --> C5[Communication Problems]
    
    G --> G1[Refund to User]
    G --> G2[Partial Payment]
    G --> G3[Task Redo]
    G --> G4[Account Suspension]
    
    F --> F1[Customer Support Review]
    F --> F2[Evidence Collection]
    F --> F3[Stakeholder Interviews]
    F --> F4[Policy Application]
```

### 10. Premium Features Flow

```mermaid
graph TD
    A[User/Worker] --> B[View Premium Plans]
    B --> C[Select Plan]
    C --> D[Payment Processing]
    D --> E[Activate Features]
    E --> F[Enhanced Experience]
    
    B --> B1[Worker Boost - $9.99/month]
    B --> B2[User Priority - $4.99/month]
    
    B1 --> B1A[Higher Search Visibility]
    B1 --> B1B[Priority Support]
    B1 --> B1C[Advanced Analytics]
    B1 --> B1D[Featured Profile]
    
    B2 --> B2A[Priority Task Posting]
    B2 --> B2B[Instant Worker Matching]
    B2 --> B2C[Priority Support]
    B2 --> B2D[Advanced Filters]
```

## Screen Flow Diagrams

### User Main Flow
```
Splash → Onboarding → Login/Register → User Home → Post Task → Browse Workers → Chat → Hire → Track → Pay → Review
```

### Worker Main Flow
```
Splash → Onboarding → Login/Register → Worker Home → Browse Tasks → Apply → Chat → Accept → Execute → Complete → Get Paid → Get Rated
```

## Key Interaction Points

### 1. Task Discovery
- **Users**: Browse recommended workers, search by skills
- **Workers**: Browse available tasks, filter by preferences

### 2. Communication
- **In-app Chat**: Real-time messaging with push notifications
- **Task Updates**: Photo and status updates during execution
- **Notifications**: Email and push notifications for important events

### 3. Trust & Safety
- **Verification**: Email, phone, background checks
- **Reviews**: Two-way rating system
- **Escrow**: Secure payment protection
- **Dispute Resolution**: Mediation and support system

### 4. Localization
- **Languages**: English, Malay, Chinese, Tamil
- **Payment Methods**: Local payment gateways
- **Cultural Considerations**: Respect for local customs

## Success Metrics

### User Engagement
- Task completion rate
- User retention rate
- Average task value
- User satisfaction score

### Worker Performance
- Task acceptance rate
- Average rating
- Earnings per month
- Worker retention rate

### Platform Health
- Payment success rate
- Dispute resolution time
- Customer support satisfaction
- Platform uptime

## Error Handling

### Common Scenarios
1. **Network Issues**: Offline mode with sync when connected
2. **Payment Failures**: Retry mechanisms and alternative methods
3. **Task Cancellations**: Refund processing and notification
4. **Worker No-Show**: Backup worker matching and compensation
5. **Quality Issues**: Dispute resolution and mediation

### User Support
- **In-app Help**: FAQ and troubleshooting guides
- **Live Chat**: Real-time customer support
- **Email Support**: Detailed issue resolution
- **Phone Support**: Emergency situations

This comprehensive user flow documentation ensures a smooth and intuitive experience for both users and workers in the Jobsy marketplace.
