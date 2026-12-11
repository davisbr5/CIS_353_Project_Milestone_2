# Social Community Database

<p>Authors: Brandon Davis and Alexander Mulder<br>
Institution: Grand Valley State University<br>
Course: CIS 353</p>

## Project Proposal and Scope

For our CIS 353 database project, we have chosen the theme of Content & Community Platforms. Our idea is to create a database of a social community for people raising awareness against scams. According to the Pew Research Center, scams are common across all age groups and 73% of adults in the United States have experienced an online scam or attack. This means that there is a real need to raise awareness about scams: how they occur and how you can protect yourself. We believe that a great way to do this is through a social community where people can share their experiences and tips for protecting themselves.

The social community will include users and employees. Users can join communities, place ad orders, rate posts, and create a community, a forum, or a post. Communities contain forums which contain posts. Posts can also have parent and child posts (for cases such as comments or responding to another user). Employees can either be moderators or part of the social community administration. Employee moderators can moderate users. Each user and employee has stored banking and contact information.

In total, our database has 9 strong entities and one weak entity (ad order). Ad order is a weak entity because it depends on an user to be identified and its order id key is not unique globally. For this reason, ad order has total participation in its relationship with the user that placed it and the post that contains it. User and post only have partial participation with ad order since they can exist independently of it. Post has total participation with the user that creates it because it cannot exist without being created. Users have partial participation with posts because users can exist without posts. Forum has total participation with community because a forum exists inside of a community. Employee has total participation with banking and contact because an employee can’t be employed without being paid and contacted. For a similar reason, user has total participation with contact because you cannot become a user of the platform without providing contact information, but users do not require banking information because only those that create ad orders need to have banking.

Finally, there is only one banking and one contact for each one user and one employee. Many employee moderators can mod many users. One user can create many posts, but each post can only have one user. Many users can join many communities. One community may have many forums, but a forum may only have one community. One forum can have many posts, but a post may only have one forum. One post may have many children posts but only one parent post. One user can place many ad orders but an ad order can only be placed by one user, and one post can contain multiple ad orders but an ad order can only contain one post. Lastly, the only multivalued attribute in our database is keywords because there can be many keywords in a post.

## ER Diagram
![ER Diagram](ER-Diagram.png)