
# Active-Directory-Home-Lab #

# This Active Directory project is a work in progress and will be updated as I continue building it.
To practice and demonstrate fundamental systems administration skills, I built a virtualized Windows domain environment from scratch using **VirtualBox**. With a **Windows Server 2022** domain controller that additionally offers DHCP and NAT routing for a separate internal network, the lab simulates a small business network (`itcorp.com`). It demonstrates core IT administration skills, including group policy configuration, user account management, and basic troubleshooting methods, designed to mimic real-world situations.

<p align="center">
<img width="761" height="897" alt="Home Lab D drawio" src="https://github.com/user-attachments/assets/21b756f4-a5cf-420c-86ac-1559cae4447a" />
<p/>

## VirtualBox - Initial Steps to Get Started
<details>
<summary>Start by downloading VirtualBox & Windows Server 2022 & Windows 11. Then configure the virtual machine hardware settings.</summary>

# 1. Download and install VirtualBox
  - To start, visit the [VirtualBox website](https://www.virtualbox.org/) and download the latest version.
  - Follow the installation wizard to complete the setup.

# 2. Download the Windows Server 2022 & Windows 11 ISO
 - To download the Windows Server 2022 ISO, go to the [Microsoft Evaluation Center](https://www.microsoft.com/en-us/evalcenter/download-windows-server-2022) and search for "Windows Server 2022." For both, select your language, and I recommend saving both ISO files in a folder outside your Downloads folder.


<img width="1259" height="1272" alt="Windows Server 2022" src="https://github.com/user-attachments/assets/482817ee-2c10-4c8e-9b9e-27b9527cf118" />


 - To download the Windows 11 ISO, go to the [Microsoft Software Download Page](https://www.microsoft.com/en-us/software-download/windows11).

<img width="1263" height="684" alt="Windows 11 ISO" src="https://github.com/user-attachments/assets/166e8148-3405-4bdd-b30f-6670e701e15d" />


# What is an ISO file?
An ISO file is an uncompressed, sector-by-sector digital replica of optical discs (CDs, DVDs, or Blu-rays) that serve as virtual installation media for virtual machines. In this scenario, I'm mounting these ISO files and booting from them in VirtualBox, much like you would with a real PC, laptop, or disk.

# 3. Creating a new virtual machine
 - To start creating a new virtual machine, open VirtualBox and click `"New"`.

   <img width="1276" height="744" alt="VirtualBox Setup" src="https://github.com/user-attachments/assets/ca911927-1c76-4c53-8379-ed6bd0ecb857" />

 - Then, starting with **Virtual machine name and operating system**, name your VM after the ISO file you are using; for example, mine is `Windows Server 2022 DC1`. DC stands for Domain Controller; I plan on adding a 2nd controller later on. However, yours can be `Windows Server 2022`.
 - Select the Windows Server ISO image.
 - I unchecked `Proceed with Unattended Installation`, then pressed `Finish`.

<img width="803" height="551" alt="VM name" src="https://github.com/user-attachments/assets/5773c593-c61a-48e7-87de-bfcefbbff209" />

# 4. Configure Virtual Machine Hardware Settings
 - Before spinning up the VM, make sure it runs properly on your PC or Laptop.
 - Now click on the settings icon, and your Windows Server settings should appear.

<img width="1279" height="746" alt="Before Spin up" src="https://github.com/user-attachments/assets/d48346a1-2dca-40df-9ad5-354d535544fd" />

 - There are a lot of settings changes you can make to make your project easier for yourself, and I will walk you through them.

**General**
 - In the `General tab`, go to `Features` in Shared Clipboard & Drag-and-Drop, and set it to Bidirectional. This feature lets you go back and forth between your PC/Laptop and the VM, and copy and paste & Drag-and-Drop files.

<img width="776" height="515" alt="VM Features" src="https://github.com/user-attachments/assets/ceb84d13-3db9-47b5-a6f1-8c40666ac492" />

**System**
 - In the `System tab`, go to `Motherboard` for the base memory increase for a smoother experience. 2048MB equals 2GB; double will be 4096MB, equaling 4GB, and so on. I will be allocating 4GB of RAM. Make sure your system can handle the load.

<img width="778" height="508" alt="System M" src="https://github.com/user-attachments/assets/d7aefc81-611c-4337-ac9b-a170d2a11411" />

- Still in the `System tab`, go to `Processor` to increase the number of CPUs for a smoother experience. I will be allocating 4 CPU cores. Again, make sure your system can handle the load.

<img width="774" height="509" alt="System P" src="https://github.com/user-attachments/assets/9affcde0-0e21-4ac1-9714-6b56c2f566ed" />

**Network**
 - Moving on to the `Network tab`, since the network adapter is already enabled on `Adapter 1`, go to `Adapter 2`, enable it, and attach an `internal Network` card.

 **Note:** `The lab uses an isolated internal network so the domain controller can provide DHCP and DNS without conflicting with my home network. Because that network has no direct route to the internet, I configured RAS/NAT on the domain controller. It translates client traffic from the internal NIC out through the Internet NIC, giving domain clients internet access while keeping them isolated.`

<img width="772" height="505" alt="Network A" src="https://github.com/user-attachments/assets/6e5d02ba-a934-42f9-b347-7b083e4acd26" />

 - Now press `OK` to save and finish.

</details>

## VirtualBox - Installing Windows Server 2022


<details>
<summary>Getting Windows Server 2022 Online.</summary>
  
 - Open VirtualBox, select the Server 2022 VM, and click `Start`.

<img width="1276" height="744" alt="Install S" src="https://github.com/user-attachments/assets/b642e96c-e249-427f-990b-2b33980e9778" />

 - Once the VM boots, set up your Language, time, currency format, and Input method, then click `Next`.

<img width="1017" height="847" alt="W 2022" src="https://github.com/user-attachments/assets/053157e7-afdd-41e6-b1d8-a059adbe1608" />

 - On the Windows setup screen, click `Install Now`.

<img width="1022" height="849" alt="iNSTALL N" src="https://github.com/user-attachments/assets/40b28306-201b-416d-8282-89ffc282c29b" />

 - On the next page, make sure to select `Desktop Experience`, then click `Next`.

<img width="1024" height="851" alt="Install desk" src="https://github.com/user-attachments/assets/a5920ffc-7e90-43c6-9914-8ff6c9019f0e" />

 - Accept the License terms, then click `Next`.

<img width="1024" height="849" alt="License" src="https://github.com/user-attachments/assets/7bbc6210-3588-4f87-8696-6ab132c9d436" />

 - On the next page, select `Custom Install`.

<img width="1025" height="848" alt="Install C" src="https://github.com/user-attachments/assets/0afda5ac-c607-4e5a-a35f-d939e358209d" />

 - On the Disk Allocation page, select the 50GB drive, then click `Next`.

<img width="1021" height="846" alt="Disk A" src="https://github.com/user-attachments/assets/a5a5c5d4-46ce-444e-9053-77baf7d95aab" />

Windows will then begin the installation process & restart itself.

<img width="1019" height="849" alt="install p" src="https://github.com/user-attachments/assets/acd5238d-8adf-41d5-808d-958c30c344de" />

 - Once prompted, enter a password. I recommend something easy and writing it down somewhere just in case; after all, this is just a lab. Then click `Finish`.

<img width="1018" height="840" alt="C settings" src="https://github.com/user-attachments/assets/aced8d4e-be65-4d01-abc6-d21ebc7a868c" />

 - When at the Windows login screen, press Ctrl + Alt + Del, then enter the password to log in.

<img width="1020" height="856" alt="W login" src="https://github.com/user-attachments/assets/1059312b-94e3-4ce3-a09f-1907d0553b77" />

 - The VM is now ready! Just repeat the process to create a Windows 11 Virtual Machine.

<img width="1019" height="854" alt="Working Server" src="https://github.com/user-attachments/assets/85d3a03b-0c4b-49c4-bc51-ae2b8ef0c601" />

  </details>

 ## VirtualBox - Fixing Mouse Lag and Display Scaling Issues

<details>
<summary>Fixing Mouse Lag and Scaling Issues</summary>
  
  - While the virtual machine is running, you will notice mouse lag and improper display scaling.
  - Go to Devices in the VirtualBox menu and select `Insert Guest Additions CD image...`.

<img width="1019" height="849" alt="Insert G A CA image" src="https://github.com/user-attachments/assets/5089fc3b-421f-496c-82f7-e9686bd8531d" />


 - Within the VM, Open `File Explorer` and navigate to `This PC`.
 - Under `Devices and Drives`, open the `CD Drive (D:) VirtualBox Guest Additions`.

<img width="1023" height="846" alt="CD Drive" src="https://github.com/user-attachments/assets/e160686d-0af6-406c-add8-918901472bb8" />

 - Run `VBoxWindowsAdditions-amd64` and complete the installation steps. Make sure it is the `amd64` application. 

<img width="1021" height="845" alt="VGA" src="https://github.com/user-attachments/assets/0cfb5359-1c95-413e-b80e-a70880c8133e" />

 - The mouse will now move smoothly, and the display scaling adjusts correctly, allowing for a better user experience.

  </details>

## Active Directory Domain Services (AD DS)

The primary server function in Microsoft's Active Directory platform that offers directory services, authentication, and authorization for Windows domain networks is called Active Directory Domain Services (AD DS). It serves as a centralized, hierarchical database that stores access rights and security policies for network objects such as users, groups, machines, and devices. To add AD DS, use Server Manager to add the role, configure it as the principal domain controller, and set up the domain itcorp.com or your own domain name to install AD DS. In the lab setting, this stage lays the groundwork for centralized management and security.

**Note:** `Windows Server 2019 does not include DNS; DNS is a separate server role, but it is automatically installed when you promote a server to a domain controller. Active Directory relies heavily on DNS SRV records to let clients locate domain controllers, so DNS is a standard component of a domain controller. Windows Server 2022 automatically installs and configures a DNS server.`

  
<details>
<summary>Installing Active Directory Domain Services</summary>

 ## Changing the Server Name

The first step is to identify the server by changing its name.

  1. Start by navigating to `Settings` and clicking `About`, then select `Rename this PC`.

<img width="1413" height="999" alt="Settings PC" src="https://github.com/user-attachments/assets/eab8606f-70b4-473c-8813-5daa4e42317f" />

 2. Now change the server name; I will be using `ITCorp-DC1`, then click `Next`.

<img width="1416" height="988" alt="Name Change" src="https://github.com/user-attachments/assets/f65359de-897b-4753-9f81-6a3755b3df54" />

 3. Now restart to commit the name change after you log back in and verify the name has been successfully changed.  

<img width="1415" height="994" alt="Restart nsme" src="https://github.com/user-attachments/assets/959dd043-616e-461c-8cb4-d5e5cec76a1b" />

<img width="1413" height="995" alt="Succ N" src="https://github.com/user-attachments/assets/136345c0-48dc-408b-aa9f-7e8eceb5d94d" />

 ## Installing Services for the Server

 Launch Server Manager

 1. When you log in, Server Manager should automatically open; if not, navigate to the Windows `Start`, then `Server Manager`.

 2. In Server Manager, click `Manage`, then add `Roles and Features`.

<img width="1412" height="1000" alt="Rols   F" src="https://github.com/user-attachments/assets/345b7fd0-62e7-417c-bf82-16063dc74f13" />

3. An installation wizard will appear; click `Next`.

<img width="1408" height="996" alt="Begin" src="https://github.com/user-attachments/assets/00a1f08e-e6d7-4c59-bb3d-0a4809dcf38f" />

 4. Choose `Role-based or Feature-based Installation`, then click `Next`.

<img width="1413" height="990" alt="Type" src="https://github.com/user-attachments/assets/7e77aee6-3c39-49b3-bf8f-46d72e207eca" />

 5. Click `Select a server from the server pool` and click `Next`.

<img width="1410" height="992" alt="destin" src="https://github.com/user-attachments/assets/24c66e12-4286-41b0-9b0f-4682f1e71b9d" />

 6. For right now, select `Active Directory Domain Services`, click `Add Features`, then click `Next`. We will come back to add more as we finish one step at a time.

<img width="1415" height="1003" alt="ADDS +" src="https://github.com/user-attachments/assets/1d15f1cc-463b-43a9-a083-50b8a1026570" />

 7. On the `Features` tab, leave everything as is, then click `Next`.

 8. On the `AD DS` tab, click `Next`, then click `Install` on the Confirmation tab.

<img width="1409" height="995" alt="ADDS in" src="https://github.com/user-attachments/assets/b20eaaea-1f39-4a80-af35-93ab195bce2b" />

<img width="1412" height="967" alt="ADDS Confirm" src="https://github.com/user-attachments/assets/d843319f-0f8e-4ef8-84bb-c31c9d2a12aa" />

 9. After the installation is complete, click `Promote this server to a domain controller`.

<img width="1416" height="963" alt="Promote" src="https://github.com/user-attachments/assets/06b97fa9-07f0-454d-a632-16f92a211a86" />

 10. Add a New Forest: I'll be using ITCrop.com. Then click `Next`.

<img width="1413" height="970" alt="D forest" src="https://github.com/user-attachments/assets/ca36163b-e0c5-4dd7-93ba-4f2d2f1f850d" />

 11. Now enter a password. I recommend that you use the same one or a slightly different one; just have it down somewhere. Then click `Next`.

<img width="1411" height="966" alt="Pass DC" src="https://github.com/user-attachments/assets/ccf824c3-a303-4716-9030-dbe8713e25fc" />

12. DNS Options: Leave unchecked and click `Next`.

13.  NetBIOS Name: Leave as is and click `Next`.

14.  Paths Tab: Keep defaults and click `Next`.
   
15.  Review Tab: Click `Next`.

16.  Prerequisites Check: Click `Install`.

<img width="1415" height="965" alt="Prerequisites Check" src="https://github.com/user-attachments/assets/407a43ed-cde0-4f49-bb7e-1e7f5c335a0c" />

 17. Once the installation is complete, the VM will automatically restart.

</details>

 ## Configuring a Static IP for the Server

Configuring a static IP on the domain controller's internal NIC provides DNS, DHCP, and routing, and must keep a fixed address so clients can always locate it. A changing IP would break domain authentication, name resolution, and internet access for every client.

<details>
<summary>Configuring a Static IP for the DC</summary>

 1. To start, access the network adapters within the VM. On the Server Manager Dashboard, click `Local Server`, then click one of the Ethernet adapters.

<img width="1458" height="969" alt="IPv4" src="https://github.com/user-attachments/assets/b9c2e66d-6c5d-473f-97dc-319383649d14" />

 2. Now we need to identify the internal network adapter and the network adapter that accesses the internet. Click `Status` after right-clicking on `Ethernet` and `Ethernet 2`.

<img width="1127" height="588" alt="NC1" src="https://github.com/user-attachments/assets/b8405a36-a27c-485d-b4c6-551ad0037999" />

<img width="1127" height="595" alt="NC2" src="https://github.com/user-attachments/assets/89224f61-e696-4150-813b-be1b6667bc64" />

3. Because of the Ethernet `Status` page, we can see the IPv4 connectivity of both adapters and the activity of bytes being sent and received by one another. Seeing that the second adapter, "Ethernet 2", is not connected to the internet and not receiving any bytes, we know that it is the internal network adapter. Your first "Ethernet" IPv4 connection may show "No Internet access" or "Internet"; in my case, it shows "No Internet access." However, I can still use Edge and access the web normally. Another way to verify is by clicking `Details...`.

<p align="center">
  <img width="726" height="443" alt="ES 1 2" src="https://github.com/user-attachments/assets/19b98ef8-8c54-41e7-87e2-f8adb3f61c60" />
</p>

 - "Ethernet" has a valid IPv4 address, along with a Default Gateway, DHCP, and DNS servers.

 - "Ethernet 2" has an APIPA address. APIPA stands for Automatic Private IP Addressing, a networking feature that allows a device to self-assign an IP address when it cannot reach a DHCP server. The assigned address falls within the 169.254.0.0/16 block, with a standard subnet mask of 255.255.0.0 (/16). This shows that Ethernet 2 looked for an IP address from a DHCP server but was unable to locate one.
<p align="center">
<img width="732" height="466" alt="NC D" src="https://github.com/user-attachments/assets/ca247d6c-6fbe-4f6d-8cb3-447edea00aff" />
</p>

 4. Now we can rename both adapters to clarify what they are intended to do. "Ethernet" will be renamed to "Internet" and "Ethernet 2" will be renamed to "Internal".

<img width="1122" height="591" alt="Rename" src="https://github.com/user-attachments/assets/e6e77011-c7be-4ab7-aba6-c014fa717103" />

 5. Configure the server IP by right-clicking the "Internal" network adapter and clicking `Properties`.

<img width="1125" height="591" alt="Internal P" src="https://github.com/user-attachments/assets/d3a689e8-a3f3-4925-8a64-706ab314ffbb" />

 - In the `Properties` window, double-click "Internet Protocol Version 4 (TCP/IPv4)".

<img width="1127" height="592" alt="IP N" src="https://github.com/user-attachments/assets/e14a7b2d-844d-4ac6-b828-36697f8dac19" />

 - Select the following IP address and set the IP address to 172.50.0.1.
 - The subnet mask will be configured as 255.255.255.0.
 - Finally, set the Preferred DNS Server to the loopback address, 127.0.0.1.
 - Then click `OK`, then restart the Server.

<p align="center">
<img width="396" height="454" alt="IP" src="https://github.com/user-attachments/assets/4e4f4fe8-0c26-40ff-9d12-e315bbb74026" />
</p>

 6. Verify the Static IP changeover by > `Local Server`, then click one of the Ethernet adapters > right-click the "Internal" network adapter > `Status` > `Details...`.

<p align="center">
<img width="362" height="434" alt="V IP" src="https://github.com/user-attachments/assets/3de9818a-fcd5-4616-81be-a62220795e7d" />
</p>
  
</details>

## Configuring Remote Access Service (RAS) & Network Address Translation (NAT) 

Remote Access Service (RAS) is a Windows Server feature that enables remote users to connect to a local area network (LAN) over the internet. These tasks are handled by the Routing and Remote Access Service (RRAS) role in this Windows Server, which may concurrently manage NAT for internal network internet sharing and VPN connections for remote access. While Network Address Translation (NAT) is a technique that maps several private IP addresses to a single public IP address so that internal devices can share a single internet connection, this feature is extended for cloud and datacenter settings by RAS Gateway, which supports BGP-based dynamic routing and multitenant situations.

<details>
<summary>Installing Remote Access Service (RAS)</summary>

## Installing RAS

  - In Server Manager, click "Add Roles and Features", then click `Next` on "Before you begin".

<img width="1463" height="947" alt="RAS" src="https://github.com/user-attachments/assets/f40eae19-1239-4729-a4b3-3faba7812624" />

<p align="center">
<img width="787" height="558" alt="BYB" src="https://github.com/user-attachments/assets/40ab290b-9437-419e-acaf-2409fc5068ea" />
<p/>

  - Select "Role-based or feature-based installation", then click `Next`.

<p align="center">
<img width="784" height="557" alt="SIT" src="https://github.com/user-attachments/assets/f14ded64-cdba-48e0-9163-61b6bbe08d56" />
<p/>

  - Select "Select a server from the server pool", then click `Next`.

<p align="center">
<img width="787" height="561" alt="SDS" src="https://github.com/user-attachments/assets/b42f8918-5ca3-48d2-8f1d-1d6071dd50d9" />
<p/>

  - For the Role, select "Remote Access", then click `Next`.

<p align="center">
<img width="789" height="563" alt="SSR" src="https://github.com/user-attachments/assets/5b85e8de-3a13-4c8d-b5c9-1c790c62f2b3" />
<p/>

  - On the "Select features" and "Remote Access" pages, leave everything as is, then click `Next`.

<p align="center">
<img width="788" height="561" alt="SF" src="https://github.com/user-attachments/assets/003962e9-fb27-4ba0-bcd6-9ca98da7f38c" />
<p/>

<p align="center">
<img width="786" height="561" alt="RS" src="https://github.com/user-attachments/assets/8178fb67-a5aa-4078-827c-178d94637c23" />
<p/>

  - Select "DirectAccess and VPN (RAS)", then click `Add Feature`, then click "Routing", then `Next`.

<p align="center">
<img width="787" height="563" alt="SRS" src="https://github.com/user-attachments/assets/be202c1a-1bc0-4264-aee5-a71bf220a737" />
<p/>

<p align="center">
<img width="419" height="436" alt="VPN RAS" src="https://github.com/user-attachments/assets/4c131dd6-61fd-4569-965a-27eef4698bd3" />
<p/>

  - Now leave "Web Server Role" and "Select role services" as is, then click `Next`.

<p align="center">
<img width="786" height="561" alt="WSR" src="https://github.com/user-attachments/assets/2e71245d-ea05-4ccf-9bb4-0419b1aae88d" />
<p/>

<p align="center">
<img width="788" height="561" alt="SRS1" src="https://github.com/user-attachments/assets/ab0e5dfa-5d8a-4f7c-98e0-719c2d8d7d9f" />
<p/>

  - Click `Install`; you can safely close the window or wait until the process is complete, then click `Close`.

<p align="center">
<img width="789" height="561" alt="CIS" src="https://github.com/user-attachments/assets/46d63f5f-0a78-45d7-8818-11686a3039c4" />
<p/>

<p align="center">
<img width="785" height="561" alt="IP1" src="https://github.com/user-attachments/assets/a4d12d9a-9301-450c-ab82-b8a06717e93f" />
<p/>
  
</details>

<details>
  <summary>Configure Network Address Translation (NAT)</summary>

 - In Server Manager, click on `Tools`, then click `Routing and Remote Access`.

<img width="1466" height="955" alt="R RA" src="https://github.com/user-attachments/assets/a79a0789-8e4d-40ef-a23a-d0a12e4e4ebb" />

  - Now right-click the domain controller (DC1), then click `Configure and Enable Routing and Remote Access`.

<p align="center">
<img width="622" height="446" alt="R RS1" src="https://github.com/user-attachments/assets/f14c9f69-881e-4593-bc63-c73002110d90" />
<p/>

  - When the setup wizard appears, click `Next`.

<p align="center">
<img width="503" height="424" alt="Wizard" src="https://github.com/user-attachments/assets/2e9f3556-bf90-4fe5-929b-e1b397f90c3e" />
<p/>

  - Select "Network address translation", then click `Next`.

<p align="center">
<img width="503" height="423" alt="Config NAT" src="https://github.com/user-attachments/assets/71fbc066-b2ca-4d52-b7d8-36c5ff61d659" />
<p/>

  - Select "Use this Public Interface to connect to the Internet", then select the "Internet" adapter that we renamed in the Configuring A Static IP section. Then click `Next`.

<p align="center">
<img width="502" height="421" alt="NAT IC" src="https://github.com/user-attachments/assets/80d75989-4b7b-4c31-b558-3af955b6be2a" />
<p/>

  - Finally, click `Finish`.

<p align="center">
<img width="503" height="420" alt="SRAM" src="https://github.com/user-attachments/assets/06533608-5bdc-4621-a4fd-3a0209ff42d2" />
<p/>

  - Now the DC1 is up and configured.

<p align="center">
<img width="621" height="442" alt="DC1 R" src="https://github.com/user-attachments/assets/b83e16e8-2248-4f89-8abf-f212bf917e1e" />
<p/>
  
</details>

## Dynamic Host Configuration Protocol (DHCP)

Dynamic Host Configuration Protocol (DHCP) automatically assigns IP addresses and network settings to devices on a network. On the domain controller, the DHCP scope (172.50.0.100-200) has the subnet mask 255.255.255.0, the default gateway 172.50.0.1, and the DNS server 172.50.0.1. When the Windows 11 clients connect to the internal network, they automatically receive an address and settings, which lets them find the domain and reach the internet through NAT.

<details>
  <summary>Installing DHCP</summary>

## Installing DHCP

  - In Server Manager, click "Add Roles and Features", then click `Next` on "Before you begin".

<img width="1463" height="947" alt="RAS" src="https://github.com/user-attachments/assets/f40eae19-1239-4729-a4b3-3faba7812624" />

<p align="center">
<img width="787" height="558" alt="BYB" src="https://github.com/user-attachments/assets/40ab290b-9437-419e-acaf-2409fc5068ea" />
<p/>

  - Select "Role-based or feature-based installation", then click `Next`.

<p align="center">
<img width="784" height="557" alt="SIT" src="https://github.com/user-attachments/assets/f14ded64-cdba-48e0-9163-61b6bbe08d56" />
<p/>

  - Select "Select a server from the server pool", then click `Next`.

<p align="center">
<img width="787" height="561" alt="SDS" src="https://github.com/user-attachments/assets/b42f8918-5ca3-48d2-8f1d-1d6071dd50d9" />
<p/>

 - For the Role, select "DHCP Server", then click `Add Features`, then `Next`.

<p align="center">
<img width="788" height="563" alt="DHCP" src="https://github.com/user-attachments/assets/7f0907a0-6c1f-4da4-8e23-abeca2982a49" />
<p/>

<p align="center">
<img width="417" height="422" alt="DHCP S" src="https://github.com/user-attachments/assets/628cf5a1-513f-41fb-ba3e-9b4f24a91547" />
<p/>

  - On the "Select features" and "Remote Access" pages, leave everything as is, then click `Next`.

<p align="center">
<img width="788" height="561" alt="SF" src="https://github.com/user-attachments/assets/003962e9-fb27-4ba0-bcd6-9ca98da7f38c" />
<p/>

  - For the "DHCP Server" and "confirmation" pages, click `Next`, then `Install`; you can safely close the window or wait until the process is complete, then click `Close`.

<p align="center">
<img width="786" height="561" alt="DHCP W" src="https://github.com/user-attachments/assets/f8a64326-0a4e-4d83-9663-7a391c64f145" />
<p/>

<p align="center">
<img width="788" height="563" alt="C DHCP" src="https://github.com/user-attachments/assets/62422054-e23b-46f6-8416-65e8474d4ed9" />
<p/>

<p align="center">
<img width="787" height="562" alt="Install DHCP" src="https://github.com/user-attachments/assets/41af2904-5e40-47db-8447-70c5491c811d" />
<p/>

</details>

<details>
  <summary>Configuring DHCP Scope</summary>

## Configuring The DHCP Scope

  - In Server Manager, click on `Tools`, then click `DHCP`.

<img width="1466" height="948" alt="DHCP set" src="https://github.com/user-attachments/assets/1ff6838e-6dbf-45ac-81da-487405aeedfe" />

  - Expand "itcrop.com" to view the IPv4 and IPv6.

<p align="center">
<img width="868" height="403" alt="p" src="https://github.com/user-attachments/assets/252d83d9-1789-4ce1-b45b-9926233c9285" />
<p/>

  - Now right-click IPv4, click `New Scope`, then click `Next`.

<p align="center">
<img width="895" height="467" alt="d" src="https://github.com/user-attachments/assets/02e1b578-9690-4782-9264-d660f63ca3cf" />
<p/>

  - Name the scope "172.50.0.100-200", then click `Next`.

<p align="center">
<img width="520" height="427" alt="q" src="https://github.com/user-attachments/assets/23144d6a-ef05-4a08-9517-672b0815b492" />
<p/>

  - For the IP Range, enter:
    - Start IP Address to 172.50.0.100
    - End IP Address to 172.50.0.200
    - Set the length to 24 so the subnet mask is 255.255.255.0

<p align="center">
<img width="518" height="428" alt="e" src="https://github.com/user-attachments/assets/17e8a606-0169-4570-a38a-8e08635b56b2" />
<p/>

  - As of now, leave "exclusions and delay" empty and click `Next`.

<p align="center">
<img width="519" height="430" alt="r" src="https://github.com/user-attachments/assets/13f90e20-2d31-4d34-9d2f-b7bab0d8dbf6" />
<p/>

  - For the "lease duration", leave it at 8 days, and then click `Next`.

<p align="center">
<img width="517" height="425" alt="m" src="https://github.com/user-attachments/assets/4e3daf26-beb5-40f4-bd9b-c6fd528fb828" />
<p/>

  - On "Configure DHCP Options", select "Yes, I want to configure these options now", then click `Next`.

<p align="center">
<img width="521" height="425" alt="t" src="https://github.com/user-attachments/assets/dda7866f-d98f-443f-9ac2-4d7586549e53" />
<p/>

  - Enter the IP address of the Domain Controller, click Add, and then click `Next`, because the clients will utilize the Internal NIC of the Domain Controller as the default gateway.

<p align="center">
<img width="518" height="427" alt="c" src="https://github.com/user-attachments/assets/a2f44bf9-7611-463a-b740-018e04a41f3d" />
<p/>

  - The ITCorp.com domain is already there, and the DNS; click `Next`.

<p align="center">
<img width="517" height="429" alt="fu" src="https://github.com/user-attachments/assets/56032dc8-904b-4a6d-807f-a9d704ce5c64" />
<p/>

  - Skip "WINS Server", and click `Next`.

<p align="center">
<img width="515" height="429" alt="WINS" src="https://github.com/user-attachments/assets/1e62b189-2692-46db-8ad1-a0bd7983994f" />
<p/>

  - Make sure "Yes, I want to activate this scope now" is selected, then click `Next` and `Finish`.

<p align="center">
<img width="520" height="427" alt="v" src="https://github.com/user-attachments/assets/d22396cb-0984-4c98-a3dd-68ac92b37b9c" />
<p/>
  
</details>
 
## Active Directory Users and Computers

System administrators use the Microsoft Management Console (MMC) Active Directory Users and Computers (ADUC) snap-in to manage users, groups, computers, and organizational units (OUs), among other essential Active Directory objects.

<details>
<summary>Creating Organizational Units (OUs) and an Admin Account</summary>

## Creating an Admin Account
  
 - On the Server Manager dashboard, click `Tools` and select `Active Directory Users and Computers`.

<img width="1460" height="952" alt="ADU C" src="https://github.com/user-attachments/assets/8abb8a28-68dd-45b2-9508-f1301e649023" />

 - Right-click ITCrop.com > `New` > `Organizational Unit`.

<img width="963" height="608" alt="OUs" src="https://github.com/user-attachments/assets/ea47519b-1a5c-4e81-ace8-bdd94e32dee5" />

 - Name the OU "ADMINS" and uncheck "Protect container from accidental deletion", then click `OK`.
 - Note: Why should "Protect container from accidental deletion" be unchecked? Even an administrator cannot remove it until the protection is removed, since that checkbox adds a Deny permission for Everyone on the OU's Delete action. That will get in the way in this lab setting.

<p align="center">
<img width="439" height="379" alt="ADMINS" src="https://github.com/user-attachments/assets/ae2b838a-7aec-4d93-ab26-f22c48f29cb3" />
<p/>

 - Now that the ADMINS folder is created, right-click the folder and select `New`, then `User`.

<p align="center">
<img width="966" height="611" alt="Users" src="https://github.com/user-attachments/assets/006bcb61-9882-44dc-b40a-75d03a1181cf" />
<p/>

To simplify the process, enter your name, then click `Next`.

<p align="center">
<img width="441" height="383" alt="ME" src="https://github.com/user-attachments/assets/68a0c51d-6ff3-4b97-91aa-c3dcdd972fa5" />
<p/>

Next, enter a password, uncheck "User must change password at next logon", and check "Password never expires"; then click `Next`.

<p align="center">
<img width="439" height="379" alt="NF" src="https://github.com/user-attachments/assets/de411bcd-39e1-4f18-a2d1-cead100bada4" />
<p/>

 ## Promoting Users To Admin

  - Now that we have a user account inside the "ADMINS" folder, we have to give it privileges by promoting it. 

<img width="964" height="616" alt="ADmin" src="https://github.com/user-attachments/assets/80fca9fd-0fe9-4252-9247-7e6e5e5c88da" />

  - To promote this account, right-click on the user and select `Properties`.

<img width="963" height="610" alt="Properties" src="https://github.com/user-attachments/assets/95b97e9a-b726-4f6a-bb5d-b7bc2e82a435" />

  - In the properties window, click Member Of, then click Add

<img width="410" height="539" alt="General" src="https://github.com/user-attachments/assets/f49098e7-22f5-4fd7-b33a-1a9e314c06dd" />

<img width="412" height="538" alt="Member of" src="https://github.com/user-attachments/assets/bdf13ca0-b20f-4e51-aac3-73f14217166f" />

  - In the "Enter the object names to select" section, input domain admins, then click `Check Names`.

<p align="center">
<img width="457" height="251" alt="DA1" src="https://github.com/user-attachments/assets/ed94252b-f914-4236-8dfb-c57ff395cd81" />
<p/>

  - After clicking `Check Names`, domain admins will be underlined; click `OK`.

<p align="center">
<img width="457" height="253" alt="DA2" src="https://github.com/user-attachments/assets/f5206c65-2625-4499-a643-497ca56395dd" />
<p/>

  - Now that the user has been added to Domain Admins, click `Apply`, then `OK`.

<p align="center">
<img width="413" height="540" alt="DA3" src="https://github.com/user-attachments/assets/f9e11dbb-6a11-44c5-bc33-f2c13685cfed" />
<p/>

  - Now you should be able to log out and sign in to your user account and have full access to Server Manager. From there, you should only use the admin user account you just created to add, delete, and manage Active Directory to practice real-world scenarios. 

  - On the sign-in page, click "Other users" and input your username and password.

<img width="1463" height="949" alt="ITCROP-Admin" src="https://github.com/user-attachments/assets/11b89c22-cb8d-40d8-8eae-c93d27356817" />

<img width="1465" height="950" alt="Other user" src="https://github.com/user-attachments/assets/a2f12b21-d3f8-44d8-a226-21bf58ec9ce6" />

</details>
  
<details>
<summary>Creating Department Organizational Units</summary>
For this lab, we will use HR, IT, and Sales as Department OUs to mimic a real scenario. 

  - To start in the Server Manager dashboard, navigate to `Tools` > `Active Directory Users and Computers`. Now right-click `ITCrop.com` > `New` > `Organizational Unit`.

<p align="center">
<img width="752" height="528" alt="HR, IT, Sales" src="https://github.com/user-attachments/assets/05a70762-1101-4e28-b7c2-da7283595cf8" />
<p/>

  - Now name the OU "HR" and uncheck `Protect Container from accidental deletion`, then click `OK`.
  - Repeat the steps for "IT" and "Sales".

<p align="center">
<img width="436" height="372" alt="HR" src="https://github.com/user-attachments/assets/bc3f157d-80bc-4e06-82c7-7d80c293dd20" />
<p/>

<p align="center">
<img width="440" height="380" alt="IT" src="https://github.com/user-attachments/assets/7f7507ce-5b0a-4f18-baf8-d90d62fc694c" />
<p/>

<p align="center">
<img width="437" height="378" alt="Sales" src="https://github.com/user-attachments/assets/a3dca97e-0ebc-4189-b0d0-70c2a6729d10" />
<p/>

  - Now all OU's have been created.

<p align="center">
<img width="755" height="529" alt="Done" src="https://github.com/user-attachments/assets/fd8ed43d-74d4-44a3-9d01-aecd0b5b8196" />
<p/>

</details>

<details>
  <summary>Adding users with a script</summary>

## How to add Users 

To add multiple users, navigate to `Active Directory Users and Computers` to see your Organizational Unit (OU) names.

<p align="center">
<img width="753" height="532" alt="OUz" src="https://github.com/user-attachments/assets/41d27989-1588-4f5d-8317-965c326d375c" />
<p/>

In this example, it will use the OU "HR". 

<p align="center">
<img width="755" height="530" alt="HR1" src="https://github.com/user-attachments/assets/b65fbe7e-269d-405e-8091-b837b037f85a" />
<p/>

Now create a folder on the desktop called "Mass Users" by right-clicking the desktop, then pressing `New`, then `Folder`. This will house the script and names.

<img width="1455" height="952" alt="Mass U" src="https://github.com/user-attachments/assets/ab45b66b-89b2-473f-9627-a6f1aed57f8b" />

In this GitHub repository, download or copy & paste the script and names. "Script for adding users.ps1", "Names.txt", and "Names2.txt".

<p align="center">
<img width="268" height="168" alt="Script   N" src="https://github.com/user-attachments/assets/acd5e671-1a68-40f4-bd26-5b3923dac718" />
<p/>

<img width="1464" height="955" alt="things" src="https://github.com/user-attachments/assets/3526b949-0727-448b-aa0f-3cc680e7ba32" />

Now run "Windows PowerShell ISE" by clicking the Windows Icon and typing it in. 

<img width="1467" height="954" alt="ISE" src="https://github.com/user-attachments/assets/32a83bfd-fd3e-4477-b7cf-98c6fee476ad" />

Click on the white paper under `File` for a new script text.

<img width="1300" height="792" alt="adq" src="https://github.com/user-attachments/assets/bc263ae6-d742-4f36-a585-ecb388b76297" />

Now click `File` > Open > then it will show "Mass Users" with "Script for adding users.ps1".

<img width="1307" height="791" alt="1" src="https://github.com/user-attachments/assets/cc012333-6218-4366-987a-b7e16ddc2f42" />

Now, because I did "Sales" already with "Names.txt", I will be changing $OU_NAME to "HR" and $USER_FIRST_LAST_LIST = Get-Content ".\Names2.txt" 

<img width="1298" height="788" alt="Change" src="https://github.com/user-attachments/assets/e19e2282-63bf-483e-96c8-cfc3fefcd481" />

In the blue text: PS C:\Users\Administrator>. Type "Set-ExecutionPolicy Unrestricted", then click "Yes to all"

<img width="1463" height="948" alt="2" src="https://github.com/user-attachments/assets/eaa3012b-72f3-49a7-af82-670aadc086f9" />

Now type in "cd 'C:\Users\Administrator\Desktop\Mass Users'". Then type "ls" to view what's in the folder.

<img width="1304" height="794" alt="3" src="https://github.com/user-attachments/assets/e84a5321-81f5-4bca-beb8-3219c17127b2" />

Now run the Script by clicking the green play button.

<img width="1303" height="791" alt="4" src="https://github.com/user-attachments/assets/66ddef33-2527-41d0-9040-3a4e37b512c2" />

<img width="1307" height="785" alt="5" src="https://github.com/user-attachments/assets/2ba708d1-ca2b-467c-b924-cb9e8d620acf" />
 
</details>

 ## Windows 11 Pro Connecting to the Server

 **Note:** `Press any key to boot from CD or DVD": This prompt only shows for a few seconds. If you miss it, the VM skips to the empty virtual disk and displays "No bootable device." If that happens, restart the VM and press any key as soon as the prompt appears. Memory and disk: Allocate at least 4 GB of RAM and 64 GB of disk space.`

`Connecting to Windows Server 2022: Use Windows 11 Pro so you can join the Active Directory domain and sign in with domain accounts, without having to create a separate local user account. Home can't join the domain.`
 

<details>
<summary>Connecting to the domain</summary>

To connect, click "Set up for work or school", then click `Next`.

<p align="center">
<img width="958" height="772" alt="Win11" src="https://github.com/user-attachments/assets/9003ec00-8226-446c-93ab-840a07b6419a" />
<p/>

































  
</details>


