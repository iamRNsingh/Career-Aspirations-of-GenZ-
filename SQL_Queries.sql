/*1. What is the gender distribution of respondents from India?*/

select Gender,count(Gender) as 'No.of respondents',
(count(Gender)*100.0/(select count(Gender)from survey))as 'percentage%' 
from survey where country="India"group by Gender;

/*2.What percentage of respondents from India are interested in education abroad and sponsorship?*/

select Higher_Education_Abroad_Self_Sponsor,count( Higher_Education_Abroad_Self_Sponsor) as'No.of respondents',
(count( Higher_Education_Abroad_Self_Sponsor)*100.0/(select count( Higher_Education_Abroad_Self_Sponsor)from survey)) as 'percentage%'
from survey where country="India"group by Higher_Education_Abroad_Self_Sponsor;

/*3. What are the 6 top influences on career aspirations for respondents in India?*/

select Career_Influences,count(Career_Influences) as count 
from survey where country="India" group by Career_Influences order by count desc limit 6;

/*4. How do career aspiration influences vary by gender in India?*/

select Career_Influences,Gender,count(Career_Influences) as count,(count(Career_Influences)*100/(select count(Career_Influences) from survey)) as 'percentage%'
from survey where country="India" group by Career_Influences,Gender;

/*5. What percentage of respondents are willing to work for a company for at least 3 years?;*/

select Likelihood_of_more_than_3_Years_Employer ,count(Likelihood_of_more_than_3_Years_Employer) as 'No.of respondents',
(count(Likelihood_of_more_than_3_Years_Employer)*100.0/(select count(Likelihood_of_more_than_3_Years_Employer)from survey))as 'percentage%' 
from survey where country="India"group by Likelihood_of_more_than_3_Years_Employer;

/*6. How many respondents prefer to work for socially impactful companies?*/

select count(Social_Impact_Mission_Rating) AS 'No.of respondents' from survey where country='India' and Social_Impact_Mission_Rating>5;

/*7. How does the preference for socially impactful companies vary by gender?*/

select Gender,count(Social_Impact_Mission_Rating) AS 'No.of respondents',
(count(Social_Impact_Mission_Rating)*100.0/(select count(Social_Impact_Mission_Rating)from survey where Social_Impact_Mission_Rating <>0 and Social_Impact_Mission_Rating >5))as percentage  
from survey where country='India' and Social_Impact_Mission_Rating >5 and Social_Impact_Mission_Rating <>0 group by Gender order by percentage desc;

/*8. What is the distribution of minimum expected salary in the first three years among respondents?*/

select Expected_Salary_For_First_3_years,count(Expected_Salary_For_First_3_years) as 'No.of respondents',
(count(Expected_Salary_For_First_3_years)*100.0/(select count(Expected_Salary_For_First_3_years)from survey))as 'percentage%' 
from survey where country="India" and Expected_Salary_For_First_3_years <> "N/A" group by Expected_Salary_For_First_3_years;


/*9. What is the expected minimum monthly salary in hand?*/

select Starting_Salary_Expectation,
count(Starting_Salary_Expectation) as count,
(count(Starting_Salary_Expectation)*100/(select count(Starting_Salary_Expectation) 
from survey where Starting_Salary_Expectation <> "N/A")) as 'percentage%'
 from survey where country="India" and Starting_Salary_Expectation <> "N/A"
 group by Starting_Salary_Expectation order by count desc;

/*10. What percentage of respondents prefer remote working?*/


select Preferred_Work_Environment,
count(Preferred_Work_Environment) as count,
(count(Preferred_Work_Environment)*100/(select count(Preferred_Work_Environment) 
from survey where Preferred_Work_Environment <> "N/A")) as 'percentage%'
 from survey where country="India" and Preferred_Work_Environment <> "N/A" and
 Preferred_Work_Environment like '%Remote%'
 group by Preferred_Work_Environment order by count desc;

/*11. What is the preferred number of daily work hours?*/


select Working_Hours_preference,
count(Working_Hours_preference) as count,
(count(Working_Hours_preference)*100/(select count(Working_Hours_preference) 
from survey where Working_Hours_preference <> "N/A")) as 'percentage%'
 from survey where country="India" and Working_Hours_preference <> "N/A"
 group by Working_Hours_preference order by count desc;


/*12. What are the common work frustrations among respondents?*/


select Job_Frustration,
count(Job_Frustration) as count,
(count(Job_Frustration)*100/(select count(Job_Frustration) 
from survey where Job_Frustration <> "N/A")) as 'percentage%'
 from survey where country="India" and Job_Frustration <> "N/A"
 group by Job_Frustration order by count desc;

/*13. How does the need for work-life balance interventions vary by gender?*/

select Full_Week_Leave_Cycle,Gender,
count(Full_Week_Leave_Cycle) as count,
(count(Full_Week_Leave_Cycle)*100/(select count(Full_Week_Leave_Cycle) 
from survey where Full_Week_Leave_Cycle <> "N/A")) as 'percentage%'
 from survey where country="India" and Full_Week_Leave_Cycle <> "N/A"
 group by Full_Week_Leave_Cycle,Gender order by Count desc;


/*14. How many respondents are willing to work under an abusive manager?*/

select count(Abusive_Manager_Acceptance)as 'No.of respondents' from survey where Abusive_Manager_Acceptance="yes";


/*15. What is the distribution of minimum expected salary after five years?*/

select Expected_Salary_After_5_years,count(Expected_Salary_After_5_years) as 'No.of respondents',
(count(Expected_Salary_After_5_years)*100.0/(select count(Expected_Salary_After_5_years)from survey))as 'percentage%' 
from survey where country="India" and Expected_Salary_After_5_years <> "N/A" group by Expected_Salary_After_5_years;


/*16. What are the remote working preferences by gender?*/

select Preferred_Work_Environment,Gender,
count(Preferred_Work_Environment) as count,
(count(Preferred_Work_Environment)*100/(select count(Preferred_Work_Environment) 
from survey where Preferred_Work_Environment <> "N/A")) as 'percentage%'
 from survey where country="India" and Preferred_Work_Environment <> "N/A" and
 Preferred_Work_Environment like '%Remote%'
 group by Preferred_Work_Environment,Gender order by count desc;


/*17. What are the top work frustrations for each gender?*/

select Job_Frustration,Gender,
count(Job_Frustration) as count,
(count(Job_Frustration)*100/(select count(Job_Frustration) 
from survey where Job_Frustration <> "N/A")) as 'percentage%'
 from survey where country="India" and Job_Frustration <> "N/A"
 group by Job_Frustration,Gender order by Gender asc,count desc;

/*18. What factors boost work happiness and productivity for respondents?*/

select Job_Satisfaction,
count(Job_Satisfaction) as count,
(count(Job_Satisfaction)*100/(select count(Job_Satisfaction) 
from survey where Job_Satisfaction <> "N/A")) as 'percentage%'
 from survey where country="India" and Job_Satisfaction <> "N/A"
 group by Job_Satisfaction order by count desc;

/*19. What percentage of respondents need sponsorship for education abroad?*/

select Higher_Education_Abroad_Self_Sponsor,count( Higher_Education_Abroad_Self_Sponsor) as'No.of respondents',
(count( Higher_Education_Abroad_Self_Sponsor)*100.0/(select count( Higher_Education_Abroad_Self_Sponsor)from survey)) as 'percentage%'
from survey where country="India" and Higher_Education_Abroad_Self_Sponsor = "Need Sponsor"group by Higher_Education_Abroad_Self_Sponsor;




