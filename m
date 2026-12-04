Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395211;
	b=Fiu/hkYje1ZGberSVTPxXmdlRtw/jeO/x9N5UrbGRn831g4d50HpB1cSGt/oXiAAMMwc
	 9V0pbvM/1J6yjzjAswyAcJzfHj7ENqKu/2e+5Z6pMfcDRVR2U7xq2d1DNraT9ZVCr0Qt3
	 De370Ph+ICtsrnxd8NOELbWTefYQGlKT/ebGKbXoxZI6RA8YHdL7FVrOmTjiLwsevb1Wd
	 RTZ+yK+J+Eihb36qJuu/D8Jdd6FaRrHQ1NsRGQmlb7OxxO7RemExGqTdBOBAi5QiykjNs
	 u5DLbvH+05irjR3ZXtmlR6ClAujWej6eKZ/Y6uNnejrgwhUmGYQRzUReMjMzg8C9idQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395211;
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
	bh=RMvQQCina67viRHqRSps53qmcPeto5znxBdaAOwTq7M=;
	b=lOoi82bJG5WQ5xEyvoDSAbnrsyhhFX91RYV/rMkAaUNA1LHNFUqtCbtO4yZwXgU31rHU
	 pms0cr63Y3Mlet08NG9cG0a/EGHD8xe9rlkl19bU+/kvU/iUPCSE+eINgnAJ5bQxvF1kt
	 51RjnpuOlCqmIbZqwP7v0zAzVOyCYO1fOEIbIUwaR9zE+IlQZkru0Nn06fIWuTmVGgbvo
	 FQmN0DrIkc9NrsCES8bqhMdDSc+xk2HX77BYh+bimmknquVq/njp3ZDPPhYGrj/g5wZ/5
	 mYmT3NNso1x4piG9Ye0jQqS+3pm9HKCsMWsFwBM0P1Jfdim3Kg4F0O50feZdCPmHY6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iqEzdCzW;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=HhP2F+cj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A35606A32C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A35606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iqEzdCzW;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=HhP2F+cj
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796395210; x=1827931210;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=4iyjLN3brTf3kqDODsWKXOOt2R4ZqowtfW4275cDfyU=;
  b=iqEzdCzWLceIkYgvHeEl8Fj1oJZ/5G7XlUtBMPjGYgaGxGME2T/SSAOX
   v+KEbviVRJ2naL4xPfvQPBSbzxDNb57GSmY2G/upbbEINqLHmTrhCL3fw
   V+MLeKYjr1cdD9iLxWFSeDn8nSdOF1fVbucod1kHdZT1cMjMqxxswlsI8
   +iGBDHvm/evb3u/pN3eSLG26i5HEyUq6jTAqD/DcXQkELGr25viER1uQX
   xHMLp6j9E5vM3fNTW8Fn/whsrNzNIhLfYmIxQo9H8Yv57ZEHEO9G879oH
   8LQZHNESswDqEZAHZAfDGb3LrqkFpp088eYISiMWbXLldwvym4mWVxSmh
   Q==;
X-CSE-ConnectionGUID: pbWp6+STTNeLZPfxc61rgw==
X-CSE-MsgGUID: oUrF5Co4TtOZ1ZQy7bC+tw==
X-IronPort-AV: E=Sophos;i="6.29,78,1794844800"; 
   d="scan'208";a="163487546"
Received: from mail-eastus2azon11010029.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.29])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 22:40:04 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eEQcfB4lF1oOkGMX4Md1er94NmtrhUGb+I9Epooz1CRY6EAmom99Y/ay7BaW2uhzgFA0VaELZ5K9TJugFkbF0Lx3GgVY5vQo+jCxsukVg+FXm/wgGUIcuIb/V/7/GXkyi6ojnKQM2uF840ARb52QAiOq0vNanLCUzi8V8G/NBgfI5qZ0xhL1sMBPjyMkbIUR9rTHkT6AvhitEu0PXLHp6KCYT6D5VifNojrnmyDJfi7cY01AmjPdbdE6fIrT7QPjr9gVW8F+6QXyBMcoNDp8F05ZDEMO1xbclCUllLuGtI/YBcuuXtCWbVUQ1B6r6Tjn0XsJ5isVeFs21GSXevH5FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RMvQQCina67viRHqRSps53qmcPeto5znxBdaAOwTq7M=;
 b=i7Witkve0RFEt8m/dU9tp0ihEasnp936crgDPc7xKwb78kOPq2LiCnXfXJyZ9+yIIBwQYpWvOdYxg6HgHdGzxKg6vdS0WdCGYJBEFbXNuApq/aEsvmT0to2Y7NAfgXcjELVKkq1xJQVVrc2rDm7fPv8flMzj2zMtDejZERH8iUlllpZIDrhTJnVZoAMZfncyG5fcC1FTgo91FBRdkXAATh4qF7jwL8ce7RdOEjC9KuK81PbsbDY6RvHoZVvnZO2x7J4WAC86A6IqH2Mj80/INnMqbc0nk88gQCLr+65Sx0fq1EmQUunK+vJh9nuXbguloLaPhl/U42flIGK/xnurXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RMvQQCina67viRHqRSps53qmcPeto5znxBdaAOwTq7M=;
 b=HhP2F+cjihkITUvB7nsCaui8xafPUOHrH/nlSYvzQP21twpujK6mQrR/pJomBhQpo9fvrsNcaOnhw4KI4OUaa5lykM1nSerxtHXt6hDtP7Zjt7A4AeqDp3ZbZPlcUMCdZFDJRTypqErA4e8mWSgU8Kf7sKyaBTS6oJWrO8DL0dM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by MN2PR04MB6975.namprd04.prod.outlook.com (2603:10b6:208:1e1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:40:00 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 14:40:00 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH 2/2] btrfs: zoned: move last_alloc in btrfs_inode
Date: Fri,  4 Dec 2026 15:39:39 +0100
Message-ID: <20261204143939.2275221-3-johannes.thumshirn@wdc.com>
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|MN2PR04MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: fc62d691-c19a-45c5-5719-08df5214798b
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|10070799003|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 BNTX4JAB6Cq2zouC1gKJAj2Z6JZ1TKqdevcPlu7vsV4hiBNpbYg2VpOoWkBHu3CM61ukFr85ITBixaY5UMKlcem9aq+CPajRoifAM5v9LZoJ/vYlcSP/a+ZJjnpZTpugqAqC97Wwq+53/rKOnoWFcvEtwtmtUZq7D5HpEuwtO4hXIMhp2rKTL0XiLXsn5i5boqZCQu+jxJebl+44snUei+IDHvXARab05j+js1TYoMz1/agwirMZUcATJDri5P+ccvK4hxd+ETqVO4kBUaQ0MSZvhk60Qt3UrlFQZTKtF9L4IgfouvnL/GSfpUm7QZn9Ns/Dx6NUgqGl3q8dMJtNO7xTScGYsS1dtLlxH/byNDKLkmX3V9t3oRiedS7jC6V3gb8MghHA0SVCHrlROD+6JnmN0FtTxl7ImygLdCJ9O9+Cgikws8GaMphZnw6PNBU9PBluilGEAE/GiNuICz5SwfWRLUwEhd3AJKOvMsa/RmDAzAtPYL2P5LXRpZES8CybanWJ0nUFqJW+dRrzRmq06V28WUR3NFR01bwE2ZP5K67htSsdXYFNqLo9rG2Rb9yW2NfkSjuvSyJ525LzrPGFtKb8LZKus2p50l0COCjds7wd4nqtQluo+ugGcfbj4rUzHokfDXZqyVmN9/rVlt3HdqWYNGtc0ghSGPwkeNmnwIs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?fhxd/9iwNqDpzmHaQlAfMiKG61PmDLF6rQ6owpSPYDUN4VRmPeC4CR/dxAvE?=
 =?us-ascii?Q?62CTVmDCpKGES3ljYlPCsP6b0HPg/tY5+1WEnpbofrgA3RrkZ9F43ktMB+yX?=
 =?us-ascii?Q?QqWYj4/DLLVER5PCv1uC9rIGxra7tv58+3LAHPCXxurqquIHA9LUOb6QE8Ep?=
 =?us-ascii?Q?4uYOn8o7I2HT81D+QPFB+cVmOCZIlPoPoGoDM79Eo1aD32undQ9ijHbO+Rzc?=
 =?us-ascii?Q?WBM+mJVsL7F6F2RqtmjHHssX66HNEJlKR3uz79CrxPV+qrh0eBQ18FJHXF2o?=
 =?us-ascii?Q?p+I/p8x3EaU+yRwbQVvGpunhzjweDCxj5wybEyxRsj5hWJENjmWN5hSAJnHs?=
 =?us-ascii?Q?gfgFN4Lvnx4Syu6xZkTqcmyyF1oGTaVyjOCjoEGSZNjM18pHjD6Wi4x4wZCP?=
 =?us-ascii?Q?+y9M/bTzPM43fHilLpFul1hmJvf2m1ypszQWRv8WdEGA6WnTZcT12p+bCJtb?=
 =?us-ascii?Q?ne6KpmrUASnmEN3CE1tV4/zyo2Twj1mv6aAQ0m/G3lP3Hn1oDqetltHXcXWs?=
 =?us-ascii?Q?wod0q1mzvI4KocuJioiyce2k6tQ7rYE+mlB7abysaD444xAXQRm4kW3jOacF?=
 =?us-ascii?Q?/jNA61f8HYNN3t5E2GLJ6RKcmrpwQaWD4MSFsZOBOjXzJ+VVl+ktV25ATh0p?=
 =?us-ascii?Q?7wUcv5RpJ7Nby71Yn/+01VE/Y2JDNqBuo+dZxcortp00XN2kvxoDenfVV/Lq?=
 =?us-ascii?Q?vie0/vfb5f0jUNAZeONPh62nrKtslJR9vik1tY7ZO94xXBYzQ2rxV3hgMsvH?=
 =?us-ascii?Q?ixqduo/jZPMssNGeZWOW1yT3xumD/5dMs2+ZEZCKedw4DUYOzEmX4+MZRGpD?=
 =?us-ascii?Q?K/+T7DyXhiTatcghxUGqCjfsd2kWvGNID13Tzq1Wdi/QABjoyLNO+bWuQ+uW?=
 =?us-ascii?Q?nOk7juYrZtyBsWJaNeRllM//khSn0DdT5mcT3d/jL1ZGMYaNj1TCTjIX/1Cf?=
 =?us-ascii?Q?/+hM0NpVr3+oDf2OcVkHKSHZ1bruniHy6j4SygJAf/mLSBIcrp+MKYev9Qg7?=
 =?us-ascii?Q?soQOVTvb93H8tk4Su4JK/LMayJS66ZR5eayjP6+UTLrzi/eIsl51q9o2g8DJ?=
 =?us-ascii?Q?lI6/tP16tUFBSEFb6Dh0qfdlustmAcynv6pShJSazlXuc8xfdlwWAO90wj/y?=
 =?us-ascii?Q?gRRIBxUmphBXYs3ieE7FMf9wjjRqU/gjMYE1yxJMF8NItrCCMYT35i4ZPQju?=
 =?us-ascii?Q?WR0SPoBYyEmJN7iPFB/NIAzg8so4DM9QgZhEsEr2e76rDUPShRbn4NSHWGie?=
 =?us-ascii?Q?SMGvZHzrH9Mhjn7S2CeQEQj+CU85CDvKE/q6it/iaI+Mt8yEZ35w4JcuXujH?=
 =?us-ascii?Q?8z4CURYPE4kW8a/xBknRYbHmCWRM/+YZ5kJrs9z5bhghHm9iIoQBlNFmu1hK?=
 =?us-ascii?Q?nA0injQ4ONiO2fE7m1ibgMNOGFbQ4/oXrpzsPrrE+PNAVxYGwVKC64HqZrVC?=
 =?us-ascii?Q?I9G/2BMe9swzDTpuh/0MYH7RZbsoQP0Arq9EH4iRja1pZrWofuY1bVNG04pp?=
 =?us-ascii?Q?MuU2iMk4An4pZwBXfng9BZimmStMbT/MtXho2tABTi64p6gcwCEoxbANVipL?=
 =?us-ascii?Q?mkfgKI3qKCk+uu1d3NXG2MyVrfd9m8cCWhu6AQ6x/2DUd8+53QPscD54kFvh?=
 =?us-ascii?Q?ZBu/Di5uu5Bx51sb0eByatLs8n16H9H8wBuU0+UsiD112Nq5o6N+I6Pu92Gs?=
 =?us-ascii?Q?iCcWT2Tt+BQjTf0SBg8Eaa2KVTz+TOeO79Db7u6C7aC2nayTg4921U/6p/x2?=
 =?us-ascii?Q?o2dI9bFjI/LP+RjhQhIR9FmBXzymBe24djGu12Nz6YvEMkeR7aCen3R39zHd?=
X-MS-Exchange-AntiSpam-MessageData-1: +ZsicQPIXtD63a948btUodiFKVYj3sariZs=
X-Exchange-RoutingPolicyChecked:
	oF8XKCZjE3tdKEuJ6o20hIj608Vj1zY26Uh2HL7cvow0eqrFg8LmIDPaN9NbZnjYvh5Az8mtg8IYIMHKhDXUvo+SzAfcY9lT/dHZpyGCWPc4W1ZhyfBBZDN3BobIl0Y80o92RzId0BbGrhcPOIXX9pG+d3HNw+n3N9NbOEY0ctsvPp9whc4C7S6xAA7SQVWqGUbn+81eOoAGBM8ZycYquQ+80LaQpmdWL8j6Ef5NwFkngGXTlKEWAo5mxseO7F/2WOzkgIF7//xEken+cR4ZDWG0BFvmPy4MFJUayUbpk95bl0yuRuJ42Sm5lVTrUWYAnym1donqe4hpY2aYzwvghA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	RFWu+9b4NhRyYKB05+PWLRgkXD3Uh8yUaM1qQFFUSslmtyuBf4S0KII3ETLQUtH3YiaMHwaRtPi7VcDr3ylkpY6VeH5YYz1096Drwf7SeLTy17uglbSsBhqa4e/clFv9sKLDxWHxNac1iNdQoMyxQDy6Ear1GQWGWBw+lsW1MCQrctdQBAiTm2XKLuiDkBY5/eOtLRW83rQfew558UkZjGMy65xtXz0+P0aEzUA1JWxiKjubEjrdXYE7MBry55ernGb7j9eDFqQkTIQeIdSPEHBNh0gtRxOI7j+bXx1Aa66Z27sl+1Cztmue8F1MgEHiYU9Iey9Km69+5sg8ead9wZ26fqspsFjDrL5QbD/AYhJ0mkz3axG+dJd/wY/tTCkka+nLPIoHsFpARUXLytgt5iN94Bbg1sGf6TmcQ0Kx4EazAj9SseNni4EnPJzAGyY+sujBaAazBJ8lbVTht1K7o5/V0n2SrCfRbFH+1j/YEW/7ynynQLVdkiEuHVbz2QPyWgFVcibNcsu2got35OAf4miQTK7UYmnb8YF0RTaitw1NTFZl6Db218UgmgVmSXr3rBi0GkPR1yu8i7XQF29hq/UW5u/Eyaknyly75JneBYhvY0RfaOSkqwSK+Xfrp+2M
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc62d691-c19a-45c5-5719-08df5214798b
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:40:00.3030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v7UXy/sqNuxT5PS46UGi+cm+ege7JEmf+9GHaqSgRHdOhW8Yy7/jVU+SrFgX5UMZjKrEPWoeKoRLXtAP5ePk9PJL8vckrgwv3RnEcpx9ks4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR04MB6975

Move 'last_alloc' position in 'struct btrfs_inode' and only touch it
from zoned file-systems.

According to slab_info the object size is 920 bytes and the slab size is
928, which means it fits 35 btrfs_inodes in one order 3 kmem cache, the
same as before.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 fs/btrfs/btrfs_inode.h  | 4 ++--
 fs/btrfs/ordered-data.c | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 289d29a25915..c4f8bd612709 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -270,6 +270,8 @@ struct btrfs_inode {
 		u64 reloc_block_group_start;
 	};
 
+	u64 last_alloc;
+
 	/*
 	 * The size of the file stored in the metadata on disk.  data=ordered
 	 * means the in-memory i_size might be larger than the size on disk
@@ -342,8 +344,6 @@ struct btrfs_inode {
 	struct rw_semaphore i_mmap_lock;
 
 	struct inode vfs_inode;
-
-	u64 last_alloc;
 };
 
 static inline u64 btrfs_get_first_dir_index_to_log(const struct btrfs_inode *inode)
diff --git a/fs/btrfs/ordered-data.c b/fs/btrfs/ordered-data.c
index ec8ca1ee7967..8b20939be83c 100644
--- a/fs/btrfs/ordered-data.c
+++ b/fs/btrfs/ordered-data.c
@@ -332,8 +332,10 @@ struct btrfs_ordered_extent *btrfs_alloc_ordered_extent(
 					     file_extent->disk_num_bytes,
 					     file_extent->offset, flags,
 					     file_extent->compression);
-		WRITE_ONCE(inode->last_alloc,
-			file_extent->disk_bytenr + file_extent->disk_num_bytes - 1);
+		if (!IS_ERR(entry) && btrfs_is_zoned(inode->root->fs_info))
+			WRITE_ONCE(inode->last_alloc,
+				file_extent->disk_bytenr + file_extent->disk_num_bytes - 1);
+
 	}
 	if (!IS_ERR(entry))
 		insert_ordered_extent(entry);
-- 
2.56.1

