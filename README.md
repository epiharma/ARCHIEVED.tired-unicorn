# Just something making everyday life easier

## Installation
clone this repository to your local directory
> git clone repolink

add den.sh script to your ~/.zshrc and ~/.bashrc
1. Open ~/.zshrc and ~/.bashrc
> nano ~/.zshrc
and/or
> nano ~/.bashrc

2. Get absolute path to den.sh script by launching the following command in your local repository folder
> realpath den.sh

3. Add to the end of the file the following
> alias den='bash /absolute/path/to/den.sh'

4. Press ctrl+O to save changes and then exit using ctrl+X
5. Apply changes by running the following command
> source ~/.zshrc
or
> source ~/.bashrc

## Usage

Run the following command to use pre-defined template
> den create

then use the menu to find the template that fits your needs, ones selected press enter to apply it

you can add your own templates and use them by adding them to templates folder, e.x. I want to have my template named "simple-js-library", then I need to add a folder named "simple-js-library" to templates folder and place there my template.

Run help command to see the same things that you just read, in case you are not readme fan
> den help