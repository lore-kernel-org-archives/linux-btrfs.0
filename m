Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797618473;
	b=CdhFCjeCCPrKA7zXya6AvUhqa79phQdH24ELDrJbsvXLNM/5FuHjWtbsiVksR6TURjHs
	 CUVhWJfzhw2Sprzez7gF57wPM9r/SCsSTASk/No9h8ndsjRoHeqPhC95dL0gld0Q4Pymo
	 ECRnN6bh/0GyuO0tuJGeLGOgcEaGmxAof4l94w823jDEwg1HNjOF6CfibjFG2VJs8uOm3
	 ixS42o4ryikki0Iem+68PmpekFjr+pGOBdV4BquK1XE2W6RbMLpleusepn7Scl9vjp0tk
	 xaelEECfcv+1EwqAZ+DqOqVdmTMdCqD3mi09yLyRnswf8Km5aKCUFliZnjemSWiGkxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618473;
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
	bh=Xp4lDjvABU0T6YqQ8HYmvcYdj/HsXPHoccY0NsgY3LA=;
	b=bhlORfL9NjOfvUCXyw9wsRjgTFDEUnK4g278ChldCTLKKH/UbJaNTmpcrtBBTJcdLuqv
	 eehH23YOabHTBKVNLqxCzB0pMUYbgMEvprFVO1L3y3ZPIdR6wsyU0UCxvaOoLbv4Mit/V
	 ocUt251qYdU/0ed2dSF6i2D+HoBNb+KOViXtb0Ng/eTVWHWjGFeQcSjHiIrZ+5bDLbhWG
	 4/HfYRfB12ohfSghPtJz/hmkPa7NU/XLYpPxFcjyFevb9jSn4BeirkKXVNX9pb8KBcT4j
	 lGN9cOKmYqC+V/nbcAJQ8xanY8+OI5Afnkr1R9vBUuz4w7EFIwJG7izWS9dO4oU6OOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=er0IiO2b;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=AU8yZi+y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9A1606A6B1
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 18:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9A1606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=er0IiO2b;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=AU8yZi+y
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797618474; x=1829154474;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=H4OgU7PuyeOSmlV5vjeBAFUwSgoXNPun03n/EA6dNIg=;
  b=er0IiO2badrjxDu8O289aJ+Y44vS15kTwH8Iiz2m96SQylclAe3/oRD3
   g0NcKz6OKEYc0QVXDmWd45HcEruNhj3AiX3Kbm9RzM5zt9TIBUgVBypTc
   Vmnj8fHZishTv3qfJzYjiJPEAiwn15Uag0v7gK9/W+G4qBeCuUNw7/Abg
   X6b8zxpa112OTGAn+n9RcUb8qIzCiEts14wcl8DKWTchQaStNGL9vaa7P
   DT3Uwck9wXK0IAhcDS6t81EqcY6oB2CqTpVnZIB/9URtV21Ad+5DM8b1q
   ksnWw0cJDTpYJvl8+R2OwG6baSnwhgIrPV2hhZ6bW3ucnbYWLu7SlNd9W
   w==;
X-CSE-ConnectionGUID: echKPyqpQaaU9rOVEftBPQ==
X-CSE-MsgGUID: cGMYIbB9SvqppqMsVN94fg==
X-IronPort-AV: E=Sophos;i="6.29,113,1794844800"; 
   d="scan'208";a="163699484"
Received: from mail-southcentralusazon11011053.outbound.protection.outlook.com (HELO SN4PR0501CU005.outbound.protection.outlook.com) ([40.93.194.53])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 19 Dec 2026 02:27:47 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vnqN8xV87+HaUWvNdoTl9ilJ0DWVppbtIYXl4HLrOEj7AfH7GB+1kSnq/H9v6luv0ySt6ekjcrzuBH2xWWFgpdoLyi5my1FkGFjXshHooKzIoWLuFMZ0fLlov7yJ2OpCbfySsoHF7+h1qNoxcILTbwMAbDk//afs6rX69TB/xE5eRhBKFhz9UjkF/CmaJxh/NWuWbpaTvO5WmcUgLD6FHRV8Az7PhJz1R8WpTuBFsRzhe6fNxww7f+Zwt6DDbrvq8rGwcCLfN2LbOdcCvPNMwugLpCBA/pJp8edjv5dq+S1Y1veJvTjmrqzyvNpm3XZ3agCP2X6+mJzJEyYiStxkqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xp4lDjvABU0T6YqQ8HYmvcYdj/HsXPHoccY0NsgY3LA=;
 b=H6OC/R1BLwWic9dsW8FO8fdz4hPffw3zcWLQuMPNZH6Y06b7lQ++8LTJ1KlowCryjo9PMqw8fsTv2puGWNWR75cQnMVTvfc3staDXYtN977hhqHxwL9urQUDpzmf3fOovpwJNDUoe6OA696FnML5VG7aKBGk0SJWYNCPP9VIMDIDpuYVTvdQVb+pzHs2ECPvnthTkZLuljje5Nu8BEuqMfhjUw8kOoDHqUTre4z6lrbBG5SDlYmtefDXgt+TSHt3RDQ9Ywr7ppPPlOPXrz/7GE/X+TQ5lbCrT7k4GI20EM9/Wyl/2jydeG0cvkKEs9iLs5bAzTckwKNEVTo9ubpuyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xp4lDjvABU0T6YqQ8HYmvcYdj/HsXPHoccY0NsgY3LA=;
 b=AU8yZi+yroGS9TWCE2ciZtL+8CyE5bHZTlHwVRs8yeGibzgQqbODbvLYEfqKkgFYwiinqzKbU0DWYYd7TRlS3zxyLBunb7FPQAP5gl5cvC7FGjddxJgLzXN6VcmnRtHpN1VrNrQc0qZwQzlIukwGaAk7BwJFbPtf4kZfMdbbs7g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV8PR04MB9293.namprd04.prod.outlook.com (2603:10b6:408:25a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 18:27:43 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 18:27:43 +0000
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
Subject: [PATCH v5] btrfs: fix circular dependency between cleaner and delayed iputs
Date: Fri, 18 Dec 2026 19:27:27 +0100
Message-ID: <20261218182727.656258-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0093.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV8PR04MB9293:EE_
X-MS-Office365-Filtering-Correlation-Id: 1df3069e-fe5b-4cfe-c8fe-08df5d349b33
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|10070799003|366016|23010399003|376014|18002099003|10067099003|261009223027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
 FYJ08SsT1Id/Fyfd3rc8lHTRAU57UfHU4feO9fDseIOc67kCjObgxeUNnvK7Dacb0n7acUDo7gof+5izFjYU9i4+qG33uyXCX0dS0MGqneIVnQVm/N55WP4lLtdKYnd5C9ZqUw4vlKjA1wTdb1vYHYBzvLvSwSWyCNsmFWaXKetOLTI84+53+KU3UAOkOISvo5D6TruY2Q5iHm4YaZ7bJG9E08yzfkJi35guSkdpdBSXnt2JoMLuTO3d0UbG0AioLjYnooBl7RR04Qkrr8RQbc7ncNcVaKArokp4hbACII+NcB5D2m/BtAml2rWrV2Z4+wNdFx+TfEcDaWoy5ouzoF1/5qLdxz92dUjd6XYNzyy5WKHnJ6XVTyhNiSWYbWZl/SJs+AbSOnjDW3BnH+KV0/OGKf0H4vGSaGt+igVtDviP2rARdqzyumLEGSr5iVN+ANNKxt2GYF6XQQ/gHgsa1MpC3izTvLUxyfgDB/G1H/l5AEhwuTLM95waty7XIg1jP6KFxZQG9PYMzTBeCcVPMhW0rv1uhaOy3mW7c4DrBmYghJx6RTh0M+UoDyviD++sA0GRX/JloWL6DkITKnXAj0ZQBn6k5HSv5itUUgBovQU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(10070799003)(366016)(23010399003)(376014)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?2FIyYZWoLWE/irijPSqZtk+mSkL6KPbfRsQ2FTh4cfwJuKnGA7yAAqSYtZ5i?=
 =?us-ascii?Q?YBjHl2SKWYerTxBm5yFSTd9qdoQu2SSLeS7XrMtKIucWlBWAPO1TsI/C12Q0?=
 =?us-ascii?Q?Qle0slVNw3kzE+DJN+mbCw8ksKWYnOOFOsk64bhSAIjE2G4txy566o3FqY//?=
 =?us-ascii?Q?P43JjkxprOQdN4YHSS0QLnGGJH1y3HZ5FuWOe41Ne8aKagK9aMcG+OylbsHZ?=
 =?us-ascii?Q?poLvhobf1C83RuqHWQpt7FvdeWGzngSAfw1jAAN3b13QuZUVUkkgCUzgZZx8?=
 =?us-ascii?Q?07X6lvtZ9idHanefuuU9O3lMEo8MTcgasvUdrCOCPJCAYkk+/phZdh5S9PP7?=
 =?us-ascii?Q?So4Kf6aGXt6Ckd+Hsc9mw442BIoy6Ky5DyhMQTMI6ptVrqYD5tUYLRecBy+c?=
 =?us-ascii?Q?S+P78K+09mPkwLFZ3ra8oolkR/P1OQyJd5DNKvmmiG8AERPQY3m+8NFx8MsO?=
 =?us-ascii?Q?pgErezUDcJryHs/6/ndOdZ8bZu8Fbi3KM+ykSNepjuearfcyYoMdDdrQI+HD?=
 =?us-ascii?Q?M7H9eMDNqwtZOvFipXX615CLwjsKy3FJ7EFVkwUgsg5r4LaUeE4DY9YBaeqp?=
 =?us-ascii?Q?lGwkw5IimxG0YgIZ0AfVdtymoOw5lwiBFFQFu7xLxYNglHKTxoLAjLwBNIyy?=
 =?us-ascii?Q?IU2qKH+/NeG3R+KM2YYuMNSSLnYY12a/d05PHZtSZFHeLv8xm6nMYJl0on9Q?=
 =?us-ascii?Q?Gwcrqy3Sjrux0CIgxFzzeoWG83z/q6DqGL9wwvo7W9jOEWMiR9jJEfjcYprL?=
 =?us-ascii?Q?8WlpOo/XvWmRInHWcPK2a8aR+QEGscw9H98lQjVoXu89j/BYfs1TX6SxQoQF?=
 =?us-ascii?Q?OspOb3wj1b9wndsNUsx0vXR/3FTeiWNP8ceyEgXax1wuYZeUJtkIctskxHcq?=
 =?us-ascii?Q?aC0qVA1fKkjEdb4Gr+L0vxtDyB/1X2SLvO+1ZPn6mi706Hn0bZMsKluAEAKr?=
 =?us-ascii?Q?Y6V9NtWwUl+ozaXpHNK8sx8HGTdffNpepuqwfh4+3diedY+RvaxY+1fCu42H?=
 =?us-ascii?Q?FrBSZ4LAy+ZxC3B1Iexp2bIuzZA/fS+o27516Et7MtAlpqHMCtY0EK29sbs1?=
 =?us-ascii?Q?hW3AviJ4aymPzatn4bgvLw3XGyorxNnAamsGowB3Q/LF/+g+sgdK8+TBN0ev?=
 =?us-ascii?Q?2Q25o8bvnnGfYGQcZCYSGH49rTRA0sdftXgFMLOKDZI/YtPXUhUY/oaiLKhy?=
 =?us-ascii?Q?dpinmXLL2h51ZCiyruBujYoVQ300SQbVsU+nTDERvEl9SRpheCCZ9u28Mbit?=
 =?us-ascii?Q?FrRPYvvqLYHttBko+Tv9TgyyVjpFZ1fnANJ3py4P2AlHvnP1UtNQI+1Q+Ymy?=
 =?us-ascii?Q?Nd8ukXt9cGE5ounv4p7nfzZyeOjMdonLGAOVgFMyzubWqzJWN3wwyoR/244r?=
 =?us-ascii?Q?C1SDM/6xxtpnKAwDTWb6G3+QIeYWFiJlj2VUEq+DoiKZiw5pNF4/kco7o6O7?=
 =?us-ascii?Q?q+LyRCy4Uu8xQVglrgp8GYe9lRxetWxOFsrqF+uvgmd4Hl22TMsrU0WECIyZ?=
 =?us-ascii?Q?qqL93fYsnmQpKSCYjKTTxLqy/emWpJQk0fT1A0wsGL4TtGAIU+FBJNqqlHhU?=
 =?us-ascii?Q?ly4Vp13jE4EuWbFJx4AsF7PtbWrjIk+XoBKfuptPbHGQdXhDMFb69rFZaikV?=
 =?us-ascii?Q?EvxaCp8t6C2iIrR4yzFPOWhWTG0+pp8v9KJDfmsGXnL2axey8rod6ehW1tSe?=
 =?us-ascii?Q?0cvgKJsLjSREpZlml+vHYW3vkp8IXTmt9U+Cfe+1a1hxh6lVU7K3dJ4FD1L2?=
 =?us-ascii?Q?11QgQqfSVQavrfKksw8Ov9N767gBvuDdxtIQD6ToWu6ihRSWKBVh8rxfSpF7?=
X-MS-Exchange-AntiSpam-MessageData-1: 4WeyaNZJsWXyNK6NzmtzvO8lxAys3vVMu4k=
X-Exchange-RoutingPolicyChecked:
	li3ORfvJ+HnZTyck0Ef0V4hUX9UV+6YYWadrKYvGf3t+rtQgRiS8bHjtqOhE1ZTFOGR0lWzK3Yihn/gFJ0yetKc5vlD8eCaB1s0lkb1MCGYoT0KOsaM0qGSYHYXlhFJAxtXPTX5tAKYCGet5S+gE8FJUCWctUicxhlJgWQap+P9bmtojVi4R2frL1jeA5t+34LjGqb0qD2daqag9hNNNP9NQf7L4e/7RV82M2o0n2dAF/nT2fr2StHSEuH2m6lsOo+VRQO5m3TXfGEIn+fzmqvVECdjrQdGe2mJt/5t5eyjulus8OPcIyvT+6pCxRaD9VEZhlCyH5DIgj40yNBtOLQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	9HSCGTMAgjvEpATH6bK1bSwV7c2xAHGJMEev8A6sbthEevU9iROPzePgIOTZLao+kxskhnbtyqEBZnYiEIhQDuOctTQLjFuPXvqidhrHZx4s75AmB7MQ7gpaKT8iP+OS18bctCCvzLThF/jcPL9SVh51VXr89lgj1rWg27lHK0IO+ru+sj1rnxDD72mXb0KlRtUxbbs3n3s5bgxPhx4zCzIXj+4OOSHKtDDJPJSVErugidsCYG1XjSt6TyGjcZ1Myn2TxbEAGhF9EJjKe0aAuOsjrFgLSXxo5Grkp3xpEaoEMjHIOhIZiXd6mncXpakfLm6ytZB41JlHUo4d/WzlJhHCkNZ6O2WMnTE5h/mPA1l6d5Nd+z710V5BAvH5EJ6frlgf+Ke814uNXJGIEVCNLqKuj5A/P00iqsrih0OONwKTbPA7yZox7k9iWoAWbmlZaRVQRSWWv48Et6XZpe68dDFGED7JzKbxqcGmkHCdA4mcCkEywk6EXOoDHfq7QVLjev2tI3X+Dp2oEb/i6jQrHkT8xn5HlIh3VLjnmBRSgL8Yy7umBO7gv8IqRbZMqMVwNp5Z8/RoSrrZGaW/xj1gTSTMbChl8s85kQv0ZBtJfDVZCKTomy+GXoWPLJMToU4M
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1df3069e-fe5b-4cfe-c8fe-08df5d349b33
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:27:43.5516
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MSGqLZtF0gBVUbz0KtX1RmrNajEBvnKIF9WK+67DloZatA/T609oiO7UzdP4rUM3CCWAUJnmKajvLW5LSvfVFoQtOVYTyQKVNXKjBckc+vQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR04MB9293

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
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
Changes in v5:
- Updated the comment in close_ctree() and removed the 1st
  btrfs_run_delayed_iputs() run in close_ctree() per:
  https://sashiko.dev/#/patchset/20261218112953.613372-1-johannes.thumshirn%40wdc.com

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
 fs/btrfs/disk-io.c    | 20 ++++----------------
 fs/btrfs/space-info.c | 11 +++++------
 2 files changed, 9 insertions(+), 22 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..365b45de429b 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4519,17 +4519,10 @@ void __cold close_ctree(struct btrfs_fs_info *fs_info)
 
 	/*
 	 * After we parked the cleaner kthread, ordered extents may have
-	 * completed and created new delayed iputs. If one of the async reclaim
-	 * tasks is running and in the RUN_DELAYED_IPUTS flush state, then we
-	 * can hang forever trying to stop it, because if a delayed iput is
-	 * added after it ran btrfs_run_delayed_iputs() and before it called
-	 * btrfs_wait_on_delayed_iputs(), it will hang forever since there is
-	 * no one else to run iputs.
-	 *
-	 * So wait for all ongoing ordered extents to complete and then run
-	 * delayed iputs. This works because once we reach this point no one
-	 * can create new ordered extents, but delayed iputs can still be added
-	 * by a reclaim worker (see comments further below).
+	 * completed and created new delayed iputs.So wait for all ongoing
+	 * ordered extents to complete and then run delayed iputs. This works
+	 * because once we reach this point no one can create new ordered
+	 * extents.
 	 *
 	 * Also note that btrfs_wait_ordered_roots() is not safe here, because
 	 * it waits for BTRFS_ORDERED_COMPLETE to be set on an ordered extent,
@@ -4538,11 +4531,6 @@ void __cold close_ctree(struct btrfs_fs_info *fs_info)
 	 * btrfs_finish_ordered_io() when we are unmounting).
 	 */
 	btrfs_flush_workqueue(fs_info->endio_write_workers);
-	/*
-	 * Run delayed iputs in case an async reclaim worker is waiting for them
-	 * to be run as mentioned above.
-	 */
-	btrfs_run_delayed_iputs(fs_info);
 
 	cancel_work_sync(&fs_info->async_reclaim_work);
 	cancel_work_sync(&fs_info->async_data_reclaim_work);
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

