Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401047;
	b=tKstO6SBP7TcBpY1NcCpAPhVa9fxquv653OSyUMkD7I//VgfDjvZF5Clz88gp6qAm3EV
	 k4ngM61uP8tCYVrcgCUMKYIOZ650pjYuvujwX3MAPRI44pfN+m46MQK9MUV5iMJiuntCX
	 VmCNPl3+2pfDpfF8z1xQzOT+23WP45MgBeDfKO6IP7fG8pJ6zzxiMr9nGWqs8Jh/tHvKn
	 7FPGb29DUl6MsTSX3XDcXDI3SgSaguZ0m7gS6bTkJfr3Ez1djWZUSF9RyoCijqL7OWeGt
	 0J/bzXxXarby5muTDBUkwnoOCvAio4QkYxU0xnExE3M/LRIVXyD3Hh/zJbgY3jR1iqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UZWjccEVVlEgAkkbt0DYgMtpkvuL+qBSlOboGAZV+/o=;
	b=QGDLPW7GjOavnm2bGbOdAR3IKjcAhL+XT3an6rTG9umRCUaz62AHri7WlTCWyt9Jpe1B
	 8nuPM/vop5BtTumFG8Lh39qzwGXy8sF4NXR9nB0ZPZuczJoM5IAgFgX9DZr6fjfCo/K3w
	 zFjJ9ziF+YQqK/ePE10Iadn3TMAXakALUwhsy2uTJUQZF67DOv7+8E9Qlv5yhRvo9yOd9
	 wuszydhZjcymuHaylTeSGd+vSkPykXdIqYYVvIs7H9QKXNUo0LXx/M7AYjFiD0QFat0mS
	 5sFSAq4OKbg+tJhmdYjpx+XT+GRHS7csIIk1VinGgVlZN72rLxy/hVxw2FcU1je0lig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RkrjM7Vn;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=F1nvtxW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55E9606A334
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 16:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RkrjM7Vn;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=F1nvtxW0
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796401046; x=1827937046;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=F0Djr+KVNIFUjDriA3DFK4lixGGmdcsw7EU5GPRIfbw=;
  b=RkrjM7Vn7lyMmoD1OkBi6AxTuNt0kQzyqrnY311womd9zaytHRD08Nip
   Z2vU0e5b3HDKULDpCjEHHeAsanWlibXejGIwKuZnGDmutJY+1hzWERCvr
   mafYe9sKrDEtFdt3wigvdUcnUwVmK1lucmaY2zHFsWTCW/ctFSCIHmEnX
   MYcDW+LWj1eL29RvwOt7SAtG6xGUk9qCPOXBoxRwldtU6uoj/bCFBLuVX
   jDoG70bm5Oa0112QGHixewtBAhTU1XnLYinjOfxSzVljjFTAxdVpAVrMr
   UNciXHSl6A5GbETvffqSu5dfIQ8WXOcdKPwcELNx7cmkMXtUBxRGnINHP
   g==;
X-CSE-ConnectionGUID: R/dmHE9cS0+yFRI/6IjcTQ==
X-CSE-MsgGUID: pU3PXu6VRo+GsN4pzzNIag==
X-IronPort-AV: E=Sophos;i="6.29,78,1794844800"; 
   d="scan'208";a="158258758"
Received: from mail-centralusazon11010059.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.59])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 05 Dec 2026 00:17:25 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eOH01EEb1GHxjWkgE6ZpXS4qmx4EhVFWCxdIGZLg+KtuPSNUNRGGoX2qvYV1QgHzkN4dn54RXZ/JTn+hyJQ6FvHvp8Izi6OzLV4Fw5iM69VaUzS/wY4DffD0rQZrKIANdimiW7k1C+oir7k8+DVAIKk2FQBagR3bmQd3iNf1LKgunhTYr1UZUAoSXSUcmC61eze7J1VDYjdNtnxpHbkscH3xsmCC20eYMEBZiD8+KFN2wHJvzRWGStZOeBVT0dnswDWCALZfLI1j29jRkB1yeJrXNHtofsGOnwp0zOsw8C0dLBAAjNAoNOMvdUHqoI7siAp1L2v8hhnr8xVUWNDahg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UZWjccEVVlEgAkkbt0DYgMtpkvuL+qBSlOboGAZV+/o=;
 b=Ixs6wOU36E1fDmqAUmKySplLQhFt4j7J9xYGeIC8SEEOK90eTrVRsfMoyoe08flyi9WtxliSHWoLsUz6BsUyfp5fqaIsubdjaEwKlIPuY5CIRiNSBmhSmOnGJnjVQjfeput3TQTwaxKkv2cOh46oG2KtdSGdFTnUhruewEHPKILV1sOFdOH3QPe45JoxO/yTQv3VscUnh0DAvkPi4P8v1nyqDY+d0HGAQN6FMcgA6eOZ1DYjZZ/e4JFqRA1svBsQv0kWUmMUlc75eCshglRbqN5rRfWHAZKDsw25VFU4D+q2Vhv9unNJVeZQNWYeqU+Z0uhGxD1HBs6bbL2kZDAvZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UZWjccEVVlEgAkkbt0DYgMtpkvuL+qBSlOboGAZV+/o=;
 b=F1nvtxW0oVvdfwTqsbNT1bx6pErU8qJvQJlAB8w0VlWEyPaBgsi1mJmNlsXpNm2vIcLoiMdUys9ro312LtOM7Hsyj9AQ7a7wfgplUA6MGY0L7EXhgSZ0nYF6n6LOvMIyRRUPX4YOTCbNnG6tDllG6bps7qZtmTYVwsRPVLp+oek=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM6PR04MB6762.namprd04.prod.outlook.com (2603:10b6:5:24f::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:17:21 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 16:17:21 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	Boris Burkov <boris@bur.io>,
	Qu Wenruo <wqu@suse.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH] btrfs: zoned: don't double unlock folios when cow_file_range fails
Date: Fri,  4 Dec 2026 17:17:03 +0100
Message-ID: <20261204161703.2290749-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0117.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::7) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM6PR04MB6762:EE_
X-MS-Office365-Filtering-Correlation-Id: 60c55fbc-c81e-49fd-ab4c-08df52221335
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10070799003|19092799006|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 13XYdAn6pxVHxCEleRsYoPsk2rdYi2bnlA3g7hLeuixlTWtjcnSbccYqrejc/NYDNc+2f48+rsG6MgErn9Soh6tvYcSShBLrRHnfE8en9cfeTyiXDyuCzpF2dGWTVXqoELGqL5qaKr8GdbCXMJoQk+l/kqroPDMNoujXVMU8UKlUMtW5w8+uCIxF1gM+yl5oH9zg5bXj0RCPS0dmjDmv4jYKMiVjkpClIH/FgtyIu7Ukbn1aUMnB5GWLTt+D612/kVB2O0ZZvzKL9UNkBpt6GywN0pKE12ZvMBs8I2CDttH+wfPBxrk4iIjUsE+rxkSue3vAsaBh6D7Cgz0K+4EhL0fN21EGkRFrVnb+il7VsEpaKS2PDBvW8d9r1WLBxtP+OGQ61j+Edr7t4SHhSpFv4daA7ZeyR1o38KR2da+ewJ3Wwr5hMVC0CFuLJeJrvB1LQJIOuwveeJ/ijCkk1jyBzSTWvZr8jh5FCL6XyZWcsX7tZ4JIcw31hlNp4BTrHulUhO0ahsooPIKRTmgraNPJGl7k8BX3tB9UY15wSvwSujLEJyMB1wDkQTisoiB9/mwMJVwzImLtvGNTzW8dNqzq2ojxldHEaunVdTgBFwz1ogIuKgryXvFfPubdrzjUAlAAAppqbwNI8GzdizKHu9SnO+haf4k5YWMnreewDk1HR0E=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10070799003)(19092799006)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?1naLfmsQDEFeP5ZhsUb6pelDqfaCMvoyvy/qcVBMWDnpxSimXyfTj2JDYMUA?=
 =?us-ascii?Q?Z624N9khMq6HT+Bqrzd4TGPm3zNCz4kShJYIYQGzWyUHyqCdUKbJDQ3ji0IT?=
 =?us-ascii?Q?mqOejmX+uDwQd/N6utGLFSDwhRk7fScT/CjMv2VzHGJt4kL7+xw/yyh6CdLn?=
 =?us-ascii?Q?6D64bMLWihaghzbG3U5Abmkzk3IusBxorssEMT67z1McUZPbIdxnkkCqkZZc?=
 =?us-ascii?Q?Mu6WXeV+2z/bP/+EWFIpy84S7Wxljqx6lqkjccH26O7WigMhZfPX/c3DYLvY?=
 =?us-ascii?Q?HcUU1jW8C0KSdNfWl7c0KheS7uVQuoB3wlPv0waIXDjviDpSHvUSqePjguLj?=
 =?us-ascii?Q?sGrISe7RKQIij8iCAtpbvoBYmJOp9vMDciu6pMV+I/fVq/7IMhtxvfk59Pyn?=
 =?us-ascii?Q?RL6MJvhoLsnv3oKT6XyZCb5eNgbEXFPZFOorEjc9DdM9Y+uPSxZEc6kGJ6d7?=
 =?us-ascii?Q?7zw7HkXdkYvUQB8JjJ/P1rpjFVpnFh3twvSITpBXCthro9jiico0+4+utcrr?=
 =?us-ascii?Q?n1cA0oI1xr02XtPJYRCJ3hKoGpNnYpTdsGSOdTjE+ifU8irOUOeD8ohaDjpj?=
 =?us-ascii?Q?Cvh7SZOQ6m+B5IXiQ+j8gylbN38Wk7Izfp4FgT8lK02PQ4vbm5D4MdTZQqFz?=
 =?us-ascii?Q?5AtbxGYGaZy5Pql7Un93T7Uf+KYwtd/uyNyxPewA8P1k6znYS/zNIcMbPocd?=
 =?us-ascii?Q?cZ20br11TlUFg/w6Wmaz1xlub+n4sFOKOJJ3PXl5vJDxIk1+9oibhes//G+p?=
 =?us-ascii?Q?bMlYtOT4drZyZxTzEPYDcGu3aJ5lCGgLvLbykH6lGbmqmBmX+qk0GLA23dJw?=
 =?us-ascii?Q?FsKrgzbdRHGHgczKb81llNAWkcqAv+FFfx0+hrwDfwOQQxIuGNQmh/u42vvf?=
 =?us-ascii?Q?1EQfmO3LdDI42C6BZZxY/I23mkLE4sChqNgIcWjit95W6besQ5QUAcLdswA4?=
 =?us-ascii?Q?Ppl5eeVOp2wjK2Z0Ap3W380B6v1COTLq7OcngBO8DQbThrDyImhGxDrGHnY0?=
 =?us-ascii?Q?OWr51C+iMng0NBjW6SVuMuX1HwjU04PTtNa5OGrHHVQME19z352qbwDT38Hv?=
 =?us-ascii?Q?0wUst8j8GeodiqaiqaToDgmMBOQ98qwIrA4Hk+/LlS+EeCjPgFDr9yIwmZx2?=
 =?us-ascii?Q?siw1ki+Tt3qgxVEma9pKYnRcRqUKXI77cWncHq2tYiBwZ4VYVE7yFTqL4Z6M?=
 =?us-ascii?Q?Yn0KtTO5xQfnzEnA9vrzM2YSgc15MakRzS4tV/xBO2vkuWu9P33tFCX8uZPW?=
 =?us-ascii?Q?YetlOCvcG7VPxW3mNEF5g96VUmmGuRX4xcBw48nY3Vjdu3fn6Udyka/AfNjL?=
 =?us-ascii?Q?0kv/7KfZp8oBSXwFwj4qeUlP3KaL0pENLOg0q7WBItQbpJP5NHnXl9NXXrO+?=
 =?us-ascii?Q?I1RxoAwmWsP7Yjj8zDkqoOBkv4LBlgIIOPw1yMPXR5SGbgoiu0MAOUagGRm3?=
 =?us-ascii?Q?0BehVmswF+0YcOaX1ZDt1EcAFPpYoZq3wqGwwQ91xXJPWHAtiw9Z1nSSMT6I?=
 =?us-ascii?Q?8KQtG0bpSBvaPi+1hYDUdj7IdkVbCKu0dsblotcJsplr8UMHU80tHPIKn5HI?=
 =?us-ascii?Q?yyCgY7uxVKzC+FWm479JlyR3WpiZ/yJwvkIBaTIgsjH67sdqvHwBx1BGJFNi?=
 =?us-ascii?Q?9/raZo/n6enTt6CnWD0MSo3o/F21nDK4K3fHoSHbFvziSHLYMGif4Ggkg7u+?=
 =?us-ascii?Q?CIZL3CnCCPwojiDT37sGTc9uFcIh6i/mXVge6XHTnq+eh7DjBGzOwLmDTD6E?=
 =?us-ascii?Q?slX5oFpXqQe7Z6Ag4JNYpf5Tx8nUszH7ibW6L/CeMHRuguOKPVOKdZGk4Xzk?=
X-MS-Exchange-AntiSpam-MessageData-1: vPks92bEbnMdKf5CMZ0QuAD9aPODp7w4DHM=
X-Exchange-RoutingPolicyChecked:
	b86rakxjTFfoSr4Ju44evWvfyQzz3ENWrQcu/rPp5w81C599faGvf9CIFamnRImFRuUYlG3KYQ9em9RTMnZXs/TfwZGg3+kLZYQjfFgrzl8AnMzm7qHDpxMrYETAGtbaDkYY/JnVnHz+EehQjqUxXjalbuStaP5tlRvOzcuRIQeJ7OP5o0vGQhDPj6Flg154jaVu6OyK3Wm9knqLPs5ETnxO19Wk79Msgdb/rHWc/NF4B07yK4XS02VRMyYqrFjM2fEwdlYnsf/NWrX2L8FJ2sT8dFCjtFIskgHkkc7phxTtUu9pSJB2UkZXHY6UsiXk//1UwWgKLQ4WMEiaPhj4WA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	OGG/XMCMcBxXAHPviy1m7GaRZRQ6Um6PbQRNtlRZXYm/pwOnGJYcdP5Z2afW805kLQYk2Dch8xEbcJsLfjKVEpE9mOBdq65gdW79vh+JdZmBHMEYTwMDkkMjbftHbyz4CMd1GmaP6kaMJqPP7JetXS/g5QMZgDYp4ii0cqHkXrEHS1SZlf98yPemiYP38/8rU4JSRtbCjjAb309ePPvKmyJLx8JyTCfYP5h7NT3WWDS9U+JAVnnr0/xgu3QYi2KLjNg8br83NSLZK3KKhm3ihGR+Hek7Fk/SGu7IVQ4GS/sT1HANA9brJKm2KHEK+zGQA3LVBjNc2o/88ygajoT8VrcDOs0I+lDyZdnZ/ZoZv+H5q2Dyu2KFydVfGfucIKVf5o9cdDkPaBCegpS+9dGhCLLVl8knTCc+KWTqAcr4CgPdws7NwKBkpSx9vF5ahOEKXMKkeslGUfLtudLQ65R2dGEcosr8mnoEFN8s+CExt2cGqlsqEGUdZPqDjSx+kb9hqxBJs/VErYeLFCyaU4zhN5E8NoMz1CN0VvNLMd5uCD4EIIpowon2kCK9Q+Kw6TXZ85rCeL3ZyCG38WnwiLooeaRwl/dMQZow+QMKS3Wan3L2EFOPbZwEx9YUDQE6BXXC
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c55fbc-c81e-49fd-ab4c-08df52221335
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:17:21.6500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s6vowndlCGzwd4kySiLd3wAMiV/p7/glksmMta6C1m3SRI69yTYjMRaYeAjyqWkpQMl9ogVuuJlwp+wr9UJe6qzxo49zwJrOq9ZwAfR9IwI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR04MB6762

When cow_file_range() fails halfway through submitting a range,
extent_write_locked_range() already unlocked locked_folio for the
submitted part, so the caller must not unlock it again.

cow_file_range() recorded the error and cleaned up the rest of the
range, but left the blocks of locked_folio in it locked. End and unlock
the locked range.

Fixes: 898793d992c2 ("btrfs: zoned: write out partially allocated region")
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 fs/btrfs/inode.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 906b1cf38607..b53ba0242240 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1648,20 +1648,32 @@ static noinline int run_delalloc_cow(struct btrfs_inode *inode,
 				     struct folio *locked_folio, u64 start,
 				     u64 end, struct writeback_control *wbc)
 {
+	const u64 orig_start = start;
 	u64 done_offset = end;
+	u64 unlock_end;
 	int ret;
 
 	while (start <= end) {
 		ret = cow_file_range(inode, locked_folio, start, end,
 				     &done_offset, COW_FILE_RANGE_KEEP_LOCKED);
 		if (ret)
-			return ret;
+			goto error;
 		extent_write_locked_range(&inode->vfs_inode, locked_folio,
 					  start, done_offset, wbc);
 		start = done_offset + 1;
 	}
 
 	return 1;
+
+error:
+	if (start == orig_start)
+		return ret;
+
+	unlock_end = min_t(u64, end + 1, folio_next_pos(locked_folio));
+	if (start < unlock_end)
+		btrfs_folio_end_lock(inode->root->fs_info, locked_folio, start,
+				     unlock_end - start);
+	return 1;
 }
 
 static int fallback_to_cow(struct btrfs_inode *inode,
-- 
2.56.1

