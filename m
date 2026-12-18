Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593415;
	b=PxtI75iZhVc45wDCfyNxC43kO62cF5ZZKJFW6tPXTczzYMrVsA9w6DlxN1yz1uiHb5wD
	 qTDOZv01ntjAKN25/r3sf/YOfNPFavVW8hQdACYugapyr0aGQiEEQU4z5s+Nl7nNGPCIH
	 YPkZXYysBD9MXCJOwS1tc0irbXCKsKyFdGD/kY0cE2iCfL+mv3f/CHSC9ZYRiIfEZ62dM
	 8ws6l0ptivzfuxVEwWSwela8kyFdBT/34BJkDxTXT6t55LRvSgmRvIOp4TWEOkylxDHOY
	 ravB/82DiAG1u3KDJC1TgzqemPGnHT0V1RSvqhQbI3izmC1j2RzouVJfbVUii+YBSrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593415;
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
	bh=zo+7PAwRyEvQd8tjDsGZ8h2dVKiUTf9E5s2rx/dYzaM=;
	b=MVbTAHG3mIfNnfaols967pEkBazqRh+G+k7oO/8e2fuADvGNNvPX5ZCYLaytJjKW/R/T
	 VFBHBUoiAvl77SKWMn8UHpynmji6T4AYsWf8SKrR0PXYh0hdfwfTiiLmWI+gq2f6gR0He
	 L0+i/8RFkSFBT70GYFo7eMlWSGVPJlQUo05J8V7pZYpIiRXWy+to9TUC/cZ0cqQawqIKk
	 QASAJ3TVj/KxQtKNhw/GlJ2xTB6kCOhoN9vN1+aPZxXrQMomPZWKtl1Jn7YyNm57Tdefo
	 C3/nN4/zh8QynHtVyj+vFDrNqTocaq2pkm0kXACkTBeCNDs9UUclY/qzcAk0OgiHrng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=B0RCIzTs;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="X5yYJj/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94555606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 11:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94555606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=B0RCIzTs;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=X5yYJj/q
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797593414; x=1829129414;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=p3vz1qobyqPXTZX8QJvWvMRCp3umt8+NRdZfpUubLvM=;
  b=B0RCIzTswaW9Ww2jqClS0hYddYiKPiPHz7m4476DkUmT4REWVE9bjL8h
   C6sElIA/vJmbaxQR4HitiTzhA3urCuEmXnm3nf5L6bpG6eCyINGSBQHoa
   jnmitzm/qOYpdm/6OXx7V41zbjTU7nIwnFcUFZfgBQoFV4Q7Z+vX2dVQV
   Dn9qTQrRI5tI29d6GTgvRbKawe6przixRYvj2N7Ww34+eoXrropKUR6o1
   lEI5VFJ+CDG5rEOBsOKmNV228cPDPkBkuUeBSoMFmzrj40FCMeGGkNEAG
   Q7hqkPzpoAXHvbnUC9ZzXP6i8C9sRVuITj30FFzPNaAiVXMgFxupMGmVr
   Q==;
X-CSE-ConnectionGUID: 6MmGgTJnQd+Dcd7ckpKmWw==
X-CSE-MsgGUID: Of4XnGH5T/qb6ZBi7wojXw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159441311"
Received: from mail-northcentralusazon11013060.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.60])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 19:30:13 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KRYpAgwdy7kttYqih1t/42ks3J+ATd/N0V8uGXhgmI5bCeSSLJIoh4B1yoPPtNimnyku4i9pZWBhwMdkc608NwrXbHCqas6SCn+it3Iy9CkASn9Wt7XN+vlUrirvNUA5UKeoMsUn92dZ3x6J9dhH6BOuTk5nsGrEyyM7TyasX3zAnCqPBzQhIYAWYWhJfVLQGmDPVxLhl5bbfUpRS1zBC930EJDbp5HKjnk3c7kdhwSQ3jzz+v1V8+schGOlFaI+/DEH/6GGtEaHKXaRbYE6tbAsh6rBZdZlCrRPHKQehVuZNTF30kClwjHO0D7QNd/QZVPaXwd9TtT46hVLbOvwQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zo+7PAwRyEvQd8tjDsGZ8h2dVKiUTf9E5s2rx/dYzaM=;
 b=X1JcXnpJ4C9OiL1JDYauw7ro+/PxD1Nr4EB1laeEn/jDgki35OWvosuSiwrGbHIcSFArDTzUtJsl9rSIriD0LfAwcXyGL6Kc53dD+at89iFr2GxFfXxj6IJ1O0s0kVCXo2y/bfttKcmEzLJQISyj7FkenSrWWlotpG9/yBDsMePCR7tXRqsAVwFmgyrFYn2Z8uRE9qJ/aSNInUH+H2bEQ9fF44w6nuOafQDRaHFigc6CpkurXOnF9JLs5/BB4yuQWrh564A6gsQxD3v261+qZHkEdGZptw73rDaj2oau8JXbKbJkpPCDKNEXRwVDUx1gpEeJRGgoq6tSl61o1gVW8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zo+7PAwRyEvQd8tjDsGZ8h2dVKiUTf9E5s2rx/dYzaM=;
 b=X5yYJj/q6ihdOSJtOfA1cxpWAeW+ivBXpm26YELeeMpexCcSf21R3UDsU6iepPt2FuoEpcAO9oGSOB7xwY7W6bXPFcKfSWHG5l5yv7mnWS9kN8N5exwop73A/TZ8kAautbVf20X7QuIzBqSgsvu3yx3SAYlHgWXHoHA/jWAToMA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV3PR04MB9123.namprd04.prod.outlook.com (2603:10b6:408:276::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:30:11 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 11:30:11 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v4] btrfs: fix circular dependency between cleaner and delayed iputs
Date: Fri, 18 Dec 2026 12:29:53 +0100
Message-ID: <20261218112953.613372-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0156.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ba::18) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV3PR04MB9123:EE_
X-MS-Office365-Filtering-Correlation-Id: 478ca676-206f-41a1-f96e-08df5cfa46d5
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|10070799003|19092799006|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 9WJcOV+4T7zgzM3a39BeqCnLwxhtfYfV0vzmtsNh79S5WWLVh7j6LJSRnCoWmkNPt9+lNM2ZB1CvaFM9rHSjyK5r6q2vA3SkwlwNDUt2aByHqg9koKSJrnvRXFTD+krzVs9sjxTAhCtMS0g9xrO5BCQPiEyoLYdkKe/zCX8IHa2m7FCn0wZoMANE9BenJPAI++1RyLnbADgQSIk5IpBZn4+pwsDdYyAZrzYWF/Z4os8q8341IDRYvhQY0tVVl/n7qEhUDA1HIHr2OwazWdzC6MHvee3PeqR6ReaRkyfRsTjoUlFkw7eNYWLBWXVVZmoAUzsWaW1jl5NwmW3oQsnKKu8XVEGfenWGkwOUmeKIKggzxfkPBGs21JBq65rNgjkuQNJpejm6vYdbVbWArW28d8UDjVtS9Vi107aYdXueJ06lWLnhfhm5a8Z1LK47gmxxu/a1d1WtLUOOfupymOCY1UNskkffQvZZKU9yrfsxaXvx/1aSVUeofwfAeaP0daItEArVoZdZqhHxuEcBOyYAKFUy6NfHjpBCtDUBlkfisLz93lf1MmYdeXUTC5HYaWEtZ/Anl/61298L6+BGTKEw6nuQvWD4lfk0tjSdho3ijcI=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(19092799006)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?3Dp9qeY7uW+5j7uEP+BzbD5CTOBVuscnigcCktbPbK318wcnMqVaKbCuyfKq?=
 =?us-ascii?Q?+iPnwxXXOdrp8NLOf1FiaBX/Vc5sct46wUFB9aKh2hu2kbvcuGB/J7MoqPGW?=
 =?us-ascii?Q?1HCGZSNow+dey/rOEuUcuL1WkSvxW269X2rDDGGq+OjZKNot57IoHpKcAOQs?=
 =?us-ascii?Q?0ye+QcwdmDCxgXnJ8ikpahIzxqSwifi8R7jr8g6OR2Y2FrN1bWmUbkoRTQK3?=
 =?us-ascii?Q?v9Ee0JkKkiLXC0TyMwtTneYk2Tc6WEaSwbMUw8wlF3UiQ+73my2W1zD4HfcI?=
 =?us-ascii?Q?6HnZkm4uf5qoOnjY/Yp9v6Xi5wn7CtsSzVAOkFqpopkvIWmW3RKcR/mrkjNL?=
 =?us-ascii?Q?U51gbPX7O0HZKhjfeSo3TG7PLAxJKSL2t1y9iuSE3ZYMufKtqOfSAOHN2ycq?=
 =?us-ascii?Q?hSXJBqArh1Uus0RIypwv1tjnRiCyjg0YUD1G3UG3llDk+BPL+9VSo+POyxaH?=
 =?us-ascii?Q?gH06EyVN7F0u9XLT2sj2B9tl6QwRL9gNCudX8FfvikhtsV4NLwdAmCjFYVU9?=
 =?us-ascii?Q?3F6G/HiOrocVbGFs0tKjz0Z22uiriIeFgraj8WrEfXlG4fc7bT08s0Vyrxuu?=
 =?us-ascii?Q?fQiia7984bqq0L2tnlqwXVzcLOhm3f4xD3FUhLdY5y8GDewjGs36dXUuBYgH?=
 =?us-ascii?Q?L0ywzFtWaO1gxYvLOmoqbS2nhYvOiGdYmVds+Xu2jFSKStkQ3lbywuD7I6xl?=
 =?us-ascii?Q?rF5igUkMgT0HaFk5BPeyslfKInuv4PbVFPKp1AdagKb2i8ictDyDcdPe5cPC?=
 =?us-ascii?Q?HeStor2CHqk2cXxt3wwt2Ly5yVvIHabRji6tTPgryDzcpYyoxxR1nJbo+XGl?=
 =?us-ascii?Q?LxBbMOHDl38SxyyUBmhh3YqOML0fm6wNJ5S00XU/6GJ2RsKkNRxEltG7IUIR?=
 =?us-ascii?Q?g6tO274THn0kOe9TuK8aZjnZRTWRXzf56PSZ+TOl2B5wElLD4tXOPVpMd+AZ?=
 =?us-ascii?Q?qYO2iUJDW9nQacWcsX9a6ZeOd1wdT8BrNy3hgM7bjl/53RBm8TqLmXFNxtZa?=
 =?us-ascii?Q?naorJ5EUqunJgynxYvR4SvlfgZxdMtAq6cbPTgdMzz364fmds0t601bHO2KS?=
 =?us-ascii?Q?NJd8zVQp3w+qCZ3MfJfCMteI3wFkAtIbAgqrFcWinYPIcmZY+TJfnpflJECq?=
 =?us-ascii?Q?T5SltZMWA5sMBCJDYvShO5rkhBxjYmUGzVsc81OnmddiaiL3ImiBnDgysKR/?=
 =?us-ascii?Q?PhlS1OfPp+ahKDHz9bv+tK99Vmb3cKXL7wfuSVzubyCjOFprgHEOwx8OFSOC?=
 =?us-ascii?Q?zgrHyA/PawbpLAUgm529ovGrOLyb74mic9tPpJ4+1OZPpTfP5qQoAEoGzvoQ?=
 =?us-ascii?Q?fVbI+7cFxi78cQ2X0GFDOy3LV0LND6mS1xtW9a25x5giRWzVgWzwHvnI0I8a?=
 =?us-ascii?Q?hICiz3jZUAPxx6R1EMnBZwQx4C0isoVtv1NVGR4Dk2dAg7H8YpKFBiqW1fAR?=
 =?us-ascii?Q?G4dkL5oNTburh0PttSuKe4fy+uNVzHNJkORQBOsf56TVbs25UFzMj33Fs0dN?=
 =?us-ascii?Q?pJ/aOKjGwPRsiHX1kW7Ouz1Ub7vfxAFDVSTIbCEAdF9xQnjAauNl/hvkvA5p?=
 =?us-ascii?Q?QcHL8sNWjecM7pXw/EBrZOxDpZxB+efUJRCNbXav5DUKpDxmoWwURG0u3Ar/?=
 =?us-ascii?Q?1WrUHEWKxBDb7po540xlBUXMmk1LisvZCpGqtJkHDordnsEUMDzC7mgYuSFZ?=
 =?us-ascii?Q?Y6IknM/N5ZMSlQiq7KJNm4d+nIuHUpAAoXc71RfJjAGpggUdNeJFUjAQzUmS?=
 =?us-ascii?Q?/Xiue3COfWpuzfLVX4FUtcujJ94rixUF+jiJ8phjgY6zC3rXI6fUPEpBoFhk?=
X-MS-Exchange-AntiSpam-MessageData-1: OTt0Iws11xeONGpZ7ip3jWWyOtpbfrRpzbQ=
X-Exchange-RoutingPolicyChecked:
	IH9Qtcns6JbqO0wwGHi/7XQzh/ny5vYYEorwephCLHIpN9yXzV0zsnwxI3KYpVfbnXjhTPXGi4AlJ3y0uwcZX+ntwLzwrZ4OTlWCB0vitaKHK+IASQYfbdSHXsIwjQu8qssbUS7PFtWAT+JQ+RFtNvOFd2Fi9sBRvSugHfoaO++zby9NUz4qYCD6XUi3nm6zsld20TMHw07YKxWub6PRyqt1PAx8LbUAO2W2zPj1QU56DZy5OoXtgiuVkyhiCwtk8F0qNZJC0VsDuFJTnkXqhBxH6GALImz1+JB4O/E7Htv6+SwXCPrE+UXS+TdyVgyTqFz4ODulvHApzG0KJgI3cg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Pp/XPzqDk5Kpzn6uQp+8pkKdmge8FyxAPK9JkfQqzK+icGnrJnJ7Vtr20yojqkLWM2+8S/r03zVQioDvPeBYf4T619m7KiWJ0HjSjPdrxEcYY/Efz84wTYPmicXRBlrTRnv5ut7bn6cAJY8PYHCgut8sQBwKufQURuwVKiXvLtX+1kXGVyQlrrNHrVb3e4kQE8aQEUjgI/P2kr0r6cU+ItdvWUP5zmIGbP8GHxw6FBeZy0qMN9ogREHH9rvlzEmljyCyWwlmiTDOdFPIUdnqVq/MTtNkqXyRlQEIkQI407KpS77KqrzTijZlanbE1ExIYvpx7ygy3UCPbK+opHhiST3jWNmMn1lgQYRKyfW1BR8EAN+ate7rIFjrRL8YJ6EIKf8YA92ijkQ9Zc0VxVcXS+iLCCmQXowYvETLYYTiAjSv18huPNyjAfhW1bz7sNutwPLyyrbLWkF5wq426pgtrVYQrdyQYmwVXQxPZ/74SQHYH4R0xePGytTK+/ERuTYrVFjR/Df9tyA4ESYUAqTH1XsBsE3sU19FGLTajguf2/zIePqMmKSCc1V8X2qKTAHvvS7WQKdcgHYsnrEkPicYPMurjfZJtd7iZxFMiI97CptJRhybQjIwdDetGnkO+u/V
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 478ca676-206f-41a1-f96e-08df5cfa46d5
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:30:11.2495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pxH0Ymxy/4t0YqRLYhbW14O/vWzOSwoFRZLobyYH0enwGfIs0eb+ePCmYKDrK4VQcEVSaUrNHQ9DdR3s+He/9oA2Ph07bGlKiuk/Qx6ltf0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR04MB9123

btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zero.
That includes delayed iputs queued after the caller ran
btrfs_run_delayed_iputs(), which are normally run by the cleaner.

When the async metadata reclaim worker waits there in the
RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
ticket in btrfs_delete_unused_bgs(), neither can make progress: the ticket
can only be satisfied by the reclaim worker, and the newly queued iputs
can only be run by the cleaner. Unmount then hangs parking the cleaner.
Only umount is reported as hung, the reclaim worker and the cleaner sleep
in TASK_KILLABLE. Seen with fstests generic/751 on zoned:

  kworker/u80:10  btrfs_async_reclaim_metadata_space
    btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
    flush_space+0x3e8/0x570
    do_async_reclaim_metadata_space+0x11b/0x310
  btrfs-cleaner
    handle_reserve_ticket+0x26b/0x710
    reserve_bytes+0x4ae/0xf70
    btrfs_reserve_metadata_bytes+0x22/0x370
    start_transaction+0x4f8/0x1580
    btrfs_delete_unused_bgs+0xa4e/0x2110
    cleaner_kthread+0x2f9/0x4a0
  umount
    kthread_park+0x105/0x180
    close_ctree+0x10c/0xaa0

Don't wait for delayed iputs in flush_space(). Running the ones queued at
that moment is enough. Iputs already being run by other tasks are no
longer waited for, their space becomes available later and the reclaim
loop goes on with the next flush states. Waiting can also loop forever if
new delayed iputs keep coming in.

Suggested-by: Filipe Manana <fdmanana@suse.com>
Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a waitqueue")
Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
Changes in v4:
- Changed the commit message according to Sashiko's review in
  https://sashiko.dev/#/patchset/20261216191822.1765189-1-johannes.thumshirn%40wdc.com
- Updated the RUN_DELAYED_IPUTS description above data_flush_states[]

Not waiting for evictions already in flight in other tasks can make data
reclaim on a full space-info fail tickets earlier. Waiting only for those
would need a snapshot of the in-flight iputs, as a plain counter never
drops to zero while the cleaner keeps running newly queued ones.

The delayed iput run before cancelling the reclaim workers in
close_ctree() (a362bb864b8d) is no longer needed after this. The
endio_write_workers flush there stays, as setting
BTRFS_FS_STATE_NO_DELAYED_IPUT relies on it, but its comment needs to be
rewritten. Both will be done in a separate patch to keep this fix small
for stable.
---
 fs/btrfs/space-info.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0c65..23f6cb561bee 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -930,7 +930,6 @@ static void flush_space(struct btrfs_space_info *space_info, u64 num_bytes,
 		 * we do our pinned bytes check below.
 		 */
 		btrfs_run_delayed_iputs(fs_info);
-		btrfs_wait_on_delayed_iputs(fs_info);
 		break;
 	case COMMIT_TRANS:
 		ASSERT(current->journal_info == NULL);
@@ -1398,11 +1397,11 @@ static void btrfs_preempt_reclaim_metadata_space(struct work_struct *work)
  *   commits, thus the next stages.
  *
  * RUN_DELAYED_IPUTS
- *   If we are freeing inodes, we want to make sure all delayed iputs have
- *   completed, because they could have been on an inode with i_nlink == 0, and
- *   thus have been truncated and freed up space.  But again this space is not
- *   immediately reusable, it comes in the form of a delayed ref, which must be
- *   run and then the transaction must be committed.
+ *   If we are freeing inodes, we want to run the queued delayed iputs, because
+ *   they could have been on an inode with i_nlink == 0, and thus truncate it
+ *   and free up space.  But again this space is not immediately reusable, it
+ *   comes in the form of a delayed ref, which must be run and then the
+ *   transaction must be committed.
  *
  * COMMIT_TRANS
  *   This is where we reclaim all of the pinned space generated by running the
-- 
2.56.1

