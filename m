Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395201;
	b=cs+5Q9+ZZvfGy4HqHfUOfmL777duBDZCPLYVNknO/nBlpMm6M5RTKjFmGcLrZVwLkmio
	 L9g/Lxb4KrTBqQb9oQyl3uhozLUpTfTosCmg40j4VjSI+VUlCwbsoQYRWHXuvarZ2eCDx
	 6AHMlepbPCFBRm8Gx/vALU5RrBPBrtjG5xAaGcKeBVVhIfPE9hIyiSKUeuPC42893bsxg
	 NrJsHo/Vgf9D7TjsvSbuVpj3d50r3mSywqmQ3kzeaeuOVv2LeJJXvR8EAVaiT269umqKk
	 Rp8CpXpGL+8TVeom1JRRrELeeAcayikZl32iLLBOlA1msuqRR8H5Uu/d0esJS/Pl7Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=GSEZ4XO4RDOp1CU7YPC56zKZnM7ufNAnt+qVYweqEVM=;
	b=L+qPJk4ghL3COL0tckLkiMUVzlI4peW9UTdZp//dyPBRRy5t8tU0ghHgbbvQGuQq/uSo
	 nOAuNEynW4FgH4D2Y4DFaIbfhxErDy3Lpdgji4FCt5Pm0CcPWpRqLk+MvcaXj85UINDVr
	 Ra6f5H/Af+skouwqqd0873cGPZog5X7zDQMKDt7tNPDQb6hx9p/ejUPXHsJhsi+l2v8SH
	 yw6vUCvVYd+sq9XmQYvtRJyrnGl2QvTBEFjNY03A5hhu9J+z3as1lUu6aYqa4fWLVgUXI
	 Kw68hVoEGb8V143EhFicWucHn2+8FNlyhAZuYh5zhSoyVOOGYPlAe889fPRhqsQqTdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="PCXUy/PE";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=CYEalF8o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798A5606A337
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 14:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798A5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PCXUy/PE;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=CYEalF8o
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796395202; x=1827931202;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=GcIsmBhsy2Ss16oCiINuqfn1iwWyr7YUB0q2qx6hIoA=;
  b=PCXUy/PE0oAMQSFhHbRxzFW4M0tbQHSIpMxgSM1wZ0rt3HzDPi6ssKnC
   SnbY/NTiLOdvUwspP74Zg3BupGY1OKAziTGf78trbMdb78LM5vk7i8T/F
   Kz/w4G8Zu26EwolNtNyZ4Ewdzhn9CzIA+kIOu+/Pb1xLNRmHC6DbxvPuE
   +BnsQqSAFzQzdOcieJH0pUQQ3Fo8EGEnk2iKW2Q8LFhd7fT/xVu30g3py
   0Rs8iplWcz4rp8Vu0XCR64FBsiuJOnQcBO1ldFsq3MJFV7yd7+fYS5W5j
   qHsVMdHDPbnwGD2n12txLrOpjan8YiE7c2ERleAjTqHYcLBL2hQAyk5W7
   A==;
X-CSE-ConnectionGUID: VjSuVmtaStynT9tpQG0BQQ==
X-CSE-MsgGUID: pMxLTJN3QQ+8qSSSRB6JHQ==
X-IronPort-AV: E=Sophos;i="6.29,78,1794844800"; 
   d="scan'208";a="162493072"
Received: from mail-westcentralusazon11013036.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.36])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 22:40:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DAioKe3GcuCABfBvIw11E+p3UUBYhfHojzwf+4dRvY0OkkPU6GMrm7VEefv+nbSS+83tpw0ISW0zvbBQBicls4LppgnzeUQ3yE/u+fez7qA9Pb9kcISxkr2YJT2yDs5uWeh58hlfn2jADue3u8W3VH26jVNpHucC0mI/qxxf8qIau+HCapK3t/2EmQ7gCSzNZFCiaRsKdrxVMpqjW6+aAApt0laXpF/j9x/VNA+/AKWsRkK58jGpFt4zIQlWmsoKiK0/qqpEY+DBOdDfD5LQS455MkXmTe385lHt4teVIb6ZgLQOPta5jJOzetkRqBTE5f2wuATJnAFpCIv5uZabKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GSEZ4XO4RDOp1CU7YPC56zKZnM7ufNAnt+qVYweqEVM=;
 b=R97wKftJl/iFut8Eq00DPiA9eubBmUWdQk6CfgZ92kNg7poZQo9Ux+DuKDbv8FhAS73xenp/7jk5yfVGv6wua849SF7TobwZpAP5Xb9hFiVP9G09hKbnxDh8KQ4bIZkesTwKi7kFQMysqzt+2Y2wVDao8SkeY25G6UZIVTNajUwf1ud1wU8DSjjzbUAptp+j6nvuLGhfkUi8121+X8aAzZ2gQgasuhUjYQXPH0HHu6riCfI7/ZQTA5voS0jGs9rGP+rB8xMn0LCkNBNkE5KT82Fx5aQNKlgu0U26AbK572L1FyEVs28hP3NL7nnPhHz1SuwLz54TKYnhpEM9vyxXnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GSEZ4XO4RDOp1CU7YPC56zKZnM7ufNAnt+qVYweqEVM=;
 b=CYEalF8oPB9McWFcz3EId2t++IhmFagaRufOOu0sBnRecdSVnVUAtMLaLGLn1jpfZYxbXEe6XI4ntwxX4neyNv9/R1Bombo3WkmnB2L0a0Nlf+Yb88rq0VWPnUcY26CfwTvGhFufQZ/uJ1xd0IYv2uaVEpUwXJGOmPGAwKU/9PY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ0PR04MB7711.namprd04.prod.outlook.com (2603:10b6:a03:321::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:39:58 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 14:39:58 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH 1/2] btrfs: zoned: keep active zones for a metadata block-group switch
Date: Fri,  4 Dec 2026 15:39:38 +0100
Message-ID: <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204143939.2275221-1-johannes.thumshirn@wdc.com>
References: <20261204143939.2275221-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0131.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9e::14) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ0PR04MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: c4088943-c58c-4744-3441-08df52147871
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|19092799006|10070799003|366016|1800799024|376014|11063799006|5023799004|261009223027099003|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 JKXYbiSdNV0HNhuMKBuwko5G7fn3V/Z0DkRg3X2kx+Mqcpt+EI2ljpYmyDhPUbaorXY5S5JRtztTlwu1QSIXIRpU4WfrCJlu8eebyBrGogpzuep4Xdgpll95eMf5PobKq1wHX7xp4kwjKsVIX6c6CQWvs7KngCCu+eQNz9wrFal92lb0iKzAU50j7PFXCFBpC6f0hTcUL8AjUc1djleErAjom1Wnkd0CDdo//oxCTIODpOPy0Op3U8ktzihhwaerL/TRC5Aa/bCING4C0uobH8p1630OHLiz+vhyP15ENUZH27hrZWeuir+jp5zDz7ZvpyF8sv7199eWxtVTg6ck0Swnl1ks6LMsFZN7mxRgIeGTupL51Eg0mJeiVWqWCkS/pDxe1P4DR4errJJg06f9Im/IsvG5EFaQgd2gyOggpssKh02m57cweZ5RDmAw9SO2Bw2sbIBF/n9jaovBg9pfJ6QyOIaWLqPZgCgB38yF2dv3kBSNd/RBk5CED4MI33h2OnK0cH0cMTs5fHhbjIbSORHD4oifD8F6dpvOcN2RFDd6jTOQBpFHDUjk3nMoVaD6P+dqjlYkKd8ZZIC+Kx5WzThXj4DmmYzv9NgTPyG8PjQUSL2CpTWnKchY+r1c4Rx8DlJPrfAeagb20Up5/kLNsAdRHJGlJmkhVePLqSjd2uk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(10070799003)(366016)(1800799024)(376014)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?RgDKk3RoIfGAZ4JxtYsemlwjjJcrJroGvYm3VbizEvQ16vsZG2ex3LDMsq5b?=
 =?us-ascii?Q?h5/gxuaSOmDv4dS0W4pjqHit9GQA135hctuzQbbH/mSATOYIcWsdrAD/ezB8?=
 =?us-ascii?Q?0et1Nqb68feDGYiRm32JisxHhF1pyLcvygrcq1mwZa7GrJivnA+CfO+5hvbw?=
 =?us-ascii?Q?eHEL0kL5bUuiVVN51m+pttTaf4vzsgzCuVngp+Jb1FU4/EHg2q7yd7sSr8Q9?=
 =?us-ascii?Q?d0XhuxSNtH+V5/6RGS9C1Il3y9rzG/ANkELN0f3kHE+VNKXh+dZGzoLfWTDo?=
 =?us-ascii?Q?abmdZZFtJrA/i9Nrgg/WyCjCsI7xlwIlP1yu+X0cQ2+4GNB5Rszm3w4xLptl?=
 =?us-ascii?Q?qdKyknOSyycl4eTyJVNQdOXJh2HxdlcKP+tWVbvjQgJp/EUSXYconGip0jtk?=
 =?us-ascii?Q?x17BBN8HYcqCqMniJIDXch7p2FosoFWATlSPBzcMTACqtJjdS6shElaNKOU1?=
 =?us-ascii?Q?4xZguoxoQqBpC2Jq+EdjfHHF5QgiT/PRS6rSUFmbj1B08HgxN6MJn/kLHVcO?=
 =?us-ascii?Q?ogRJ8FUoF5buYD7pD5rs6igqBdPHEb097gRfg+1mL53OmhEuxKPyhABnf9AS?=
 =?us-ascii?Q?fmOliJ0ucSSsnA9ktFXNrQIiUIrd2dr6fZsJGJpSpWyRzJ6h2YYzcMWsFrD0?=
 =?us-ascii?Q?gmqOhcxVtsiCqTySyHJHWXBEqMc7gFjA6HW0kbNhCRALv3vor2SvCOCgN83B?=
 =?us-ascii?Q?NdP2no7DfJVMLrMZybyCBcr/Aaqt1Q2DMonV7pXf0Z7SwR9bee3evo5T4zks?=
 =?us-ascii?Q?AqLzNSfq/QKWOPW/sWz0oM2nA8A9GDqeugurR9fy6gsTf7m4+pFtLFoERxLY?=
 =?us-ascii?Q?VOES+zzNZasmFS7TtWnf9tbQpjeWxE/mKDEdHkmDlYvZT2d1xYUMQQi2Xxvt?=
 =?us-ascii?Q?0zld0QRLMYTDQR4B4t8hr8eFx6Ns4mpfWQlpkEH0qgYAk2Pwbx5gx0gS0e7l?=
 =?us-ascii?Q?1HvEmYB8xEf089Av0mwS9DoyWNseL4hCa3CZoYGNVm7UtzlV3lWuQMFU5/7f?=
 =?us-ascii?Q?t/BaCcJIReLBME65qsGqVQ2Ga+HHxZeuZx7v45q2TesfyUqochLN10QRWUSS?=
 =?us-ascii?Q?46e4xDnwXc7btSqRi98ev5cdpUsijuhGFGSs8n7JAh4JL+FNHckUQLgFWUmh?=
 =?us-ascii?Q?0DdRKtPRpOCTs3nlLLYZzJ6cQ6Ay31ugFHrb+5Co6XKfJNxvQhsh1YaVS28m?=
 =?us-ascii?Q?vY/7ir5QCTAcgHk1F+wHmLrIDXtOubDadh0L5gTP4ANgj9/yLSi1sHCoUxP5?=
 =?us-ascii?Q?iZJRIft98lTN/T7h2GnIf2gINrELc+UkZ1WJu/9k0L8s1l0QrUV/uVzCfBue?=
 =?us-ascii?Q?oYkY62Pr3zXUtnKs8lWF7zVzAVB4eJpYkh98nAAAVi6qxapn3L75xd5NX/P7?=
 =?us-ascii?Q?hUfbNcWW4pA8GjqfO6H2p11pWfRH2oYTaFsippGKCZxqlqZzw6s5LMyhYdtL?=
 =?us-ascii?Q?v4mP2R+0kEliFt7bXE37WxWVOWYUCN8SNhRwjkUAKbLjKaNd2BhLAW0fNk+F?=
 =?us-ascii?Q?wmvDMM3MyyJNSDaw67ZNTTrLeCNsf/5+2LuodBU8wUce9nNKmM60Gks3Yuot?=
 =?us-ascii?Q?cDzqhA9QQDc+Jt72AWrIVriDglgmy+Bn3owAPQ3v+qUaS9IvYx4d+ZFASt0S?=
 =?us-ascii?Q?dLIDtpaYvt/cKKQCzaMBTZRgNRS5PXrwGf4IDhSz0sFL0d3ZKWH+7aNATt16?=
 =?us-ascii?Q?BX/ZOk5bSEA+Gx7sJ0SWRvXqeztH/8Bz8OUJnsaB/Lzzi8vgeTJ3R2JR7CXb?=
 =?us-ascii?Q?8nbR9bARTY5ta/ayzly0wfFyuqgisIp4V58PyAqgz0gB/08LoUHvgJ+6qXvD?=
X-MS-Exchange-AntiSpam-MessageData-1: Sn0d1MBkNeuE+vYt0AtyzJ7cG9h/t2ChWD4=
X-Exchange-RoutingPolicyChecked:
	MYWI+e0A/nusEJPS0WoKBSPTE9QnWi5pW589mtJfu027m9ZyNbcwGrUQ36eDMm5mcQ5Z0Rs2DCT63arb6OgYOjfy1RT4AnGVLf/SmNfLDBR15RouOCPiavRDHshwM4jaiiSrvwYTio6Fl6tiF0D2HUNopBeUZxJpypXdWohIfqHqVZsEl/MuoEazJ8tc+UvT+48Tl/hJKC67J6nBL38x9G0FYWxC53JDriRlDwhlVo3+KtJ2QZNA3Un0cTCOIRXDk8OSCNp5Wkbg4i9NbMaMokWccLrHyyt/EGo+DNuxatR7QpRo+mwRCyK5w3Al5okCbZuyFPE8HFqbzzh9IxqoHQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	uZNZbDYmP/0BCuVCrEUZh4e3gZmpoXQyhKF3UegRRezxj7Xty0EqTn+1h+zF8YXFbdR+pVoF04FafVGehLWdwGcF8uLCKLFt/QA1i5m5mqfFoc/SyW5hQa5ZIIA+o0gWmeL0xtPIVZp3oJLCm9Gy3dJWaEjuioGOPmmxzpNMRtzbwmfN3L1QMznGlwTcbZiMGV6KabNpgQULz8duibvpsIyY2GQ6CM/9OHuARSyRiCoWyGO7nXh0qK/08aXjbxw6nyuPrldHcZc6H1sK/DU22BaU89bCoIT/Rr3dps9agTteq46MlTAxhJvkwjLGiK3NjP4/iaF+z0WGHKNDnqyfrukiIE7Sztm3DToO8neq4UBaPs6ka2T5lIM6+YlZM+4//wwKNbleNAdg7C34eDZg8oTcsSVxoTXSomMRZhKM5Fsfuu24CBeZSRMJEFZFDlbM0ncyc1bVPGVM6e/39lRSb3oUh59gQb/6db6kvfH3dR05FzYbDogpI2n0qRqnVMRv47dkdoGvJ72x7MvlJ57y7xFdx6eAD5M6lZTwd+oVsZpjLU5sqfChxMz+SjeK0JcHjrBLtyi/ITS00uQ0K/1wFaUAWvGhMQeG0ivtJwdvZVOWdEsuFTt4XN1jBrLApkoB
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4088943-c58c-4744-3441-08df52147871
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:39:58.5556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HV/5107HUmDbn1goI3x4S3K91ZinMVtFGt6FCZDOZh0yTbOy2CNjY+a6LW+r1Cu/a1zOz6Xlv6CLEeme9mKQ355CF3Pyn3jOFMT6XfaEQoo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB7711

btrfs_can_spare_active_zone() lets data take a new block-group as long as
one zone is left on top of the reservation and the GC spare. With the
metadata, tree-log and system block-groups active the reservation is zero,
so data keeps activating zones until only one is left.

Switching to a new DUP metadata block-group needs two zones, while the full
one keeps its zones until its zone finish has completed. Activating the new
block-group fails and the transaction commit aborts:

  BTRFS error (device vda): error while writing out transaction: -EAGAIN

Also keep back the zones needed to switch the metadata block-group, two for
DUP and one otherwise. Clamp a negative reservation like
btrfs_zone_activate() does, it holds nothing back.

Fixes: 61653f46ee23 ("btrfs: zoned: allocate a new block-group per file")
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 fs/btrfs/zoned.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 23c79191a7d8..046bd120b4fc 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2763,22 +2763,32 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_info *fs_info, u64 flags)
 {
 	struct btrfs_device *device;
 	const int needed = (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
+	int meta_switch;
+	unsigned int seq;
 	bool ret = false;
 
 	if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
 		return false;
 
+	/* Keep enough zones to switch to a new metadata block-group. */
+	do {
+		seq = read_seqbegin(&fs_info->profiles_lock);
+		meta_switch = (fs_info->avail_metadata_alloc_bits &
+			       BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
+	} while (read_seqretry(&fs_info->profiles_lock, seq));
+
 	rcu_read_lock();
 	list_for_each_entry_rcu(device, &fs_info->fs_devices->devices, dev_list) {
 		struct btrfs_zoned_device_info *zinfo = device->zone_info;
+		int reserved;
 
 		if (!device->bdev || !zinfo || !zinfo->max_active_zones ||
 		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state))
 			continue;
 
+		reserved = max(READ_ONCE(zinfo->reserved_active_zones), 0);
 		if (atomic_read(&zinfo->active_zones_left) >=
-		    READ_ONCE(zinfo->reserved_active_zones) + needed +
-		    BTRFS_ZONED_GC_SPARE_ZONES) {
+		    reserved + needed + meta_switch + BTRFS_ZONED_GC_SPARE_ZONES) {
 			ret = true;
 			break;
 		}
-- 
2.56.1

