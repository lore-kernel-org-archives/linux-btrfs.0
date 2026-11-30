Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036197;
	b=0rTqdJ6AeovcdqnDe5DlRfpZvsQYNfa/DQxdelmlSntQjkrMlf3grnaGOJg9eQ8ClukK
	 YxLlTYoHbgzhYKHbF5LuqohFnyOj74r9xDJhyG8Y1eApZ9HdVBWS5scHPDZVbxRVY5vz5
	 xsIrNr/z5ZJvwZkxCKS69IwjMqLN8BETWtprUsWQnWdIeJ0UsafGL/xpSA01lQoNlmA8d
	 LVuT4qTr64Zi2WnlDqGJGfSyPwvot5QyD1gp/xiIwqnyfTonc2clCzNbhNxpTQFoNybfW
	 vknBa5kqrYBN9fxVGwN5/QOjsnpeBUwijA1coQqgNIbAMt5+B959WzObLMn0uv917yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036197;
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
	bh=ueptXdwQhRA4UDWsxyLQD1Biv1at7C6A0+4ohTJQrV8=;
	b=t6ooXcWPjKlc1Ei2rD76gWqTESv7GxDLKuWCYmyYCu8QvM6+0CIjfbwpSdOivbBNbSkz
	 2lBVoNg6Xb3xPE17QYCPFIGAXZjKoFYzaadzAaDazful4LKsC3OOkWDW310vX6u9Laa5x
	 R6GJgsODR1XY0hpJW5SG69sncXnO9iQ5wD5bSOMwLfun0j1SjtTvRNoZcM0m+GGDgBzdQ
	 s6F9WrB20i7A+3J1OiVnMR4PSd/ZYGQiFixCBGAETh712oB8CqbTpEru2/Oiqgq92MBRU
	 txOCVeeMcz/6SWE8p/RGBjhNNA37sSaVOx5+lXLrw+qMxEb5RqYMulL5rb6W4toiZ3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fGFqwIKp;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=BAfLFVtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB21F606A32F
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB21F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fGFqwIKp;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=BAfLFVtQ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796036196; x=1827572196;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=D0T4qXZ366SR7RuMt0ao3Jc0yK0KKI9wn5LbgRAWi5w=;
  b=fGFqwIKpugZ1j3LYVj45HNGC306cEFx41o4SZrxm68sxfTNF5xPc7l+O
   sggD4XuOTXqh7njtirTXhbTEGwttPsEaB8B/2tByYt0kfuWry1JEGLRWb
   b0g0ICvbQbKGiSX+b0sU24tlCuCNGCPiBcrVjylEX82jU94K1bSamRLUp
   K2s7UDbpoDACqREgUkmi5Ba5GNbqCNYhc8J8EncxHriCJ2qInbVryIMyu
   QNnIbkNgVGaIxmfRbBPBJz97X3K6Viza1SlziLaq0hffCAQdZl6Xc3l3V
   w0O7d3hG8UxYpEKKgGXUikoKaj2vFww0T9XebLhlNPUIVmdY0HTKp/fee
   A==;
X-CSE-ConnectionGUID: bri/kdfFQfC4OMzZo9jJZQ==
X-CSE-MsgGUID: HZnedgJ8QQekqqnV7BL/Qw==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="157848775"
Received: from mail-westcentralusazon11010036.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.36])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 18:56:35 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o3ieR9a8ZrzU9saWJv8Y6LSVUZyPEMTo4bEXoc/qanmTk+d9HIp40K/LUzDTf726OZUkvR1w/rbRFm0FFGaoGBeniz8wB/ttjRJQ0+3ltvxEwyMaV/KvrkFc5Fdh/1btuR6vNW9HuxNqpZv7OA6/W8GrIlHaXj64ODapHNnCJ7rp49JYDwi9E4G8av95xngywhWib/CiZQwlkjHOAcbVMmBE/0gwAFovwqicCqBwlXe4a6CjVNllMvCKcQ8R+QoKOP/dDTONpQyXlWTQQ28W8WUfHeIdBpQDXW3/J3w3twpGFUBZ17/FRBAALAGyqE3lMiWZoA6tw1JWgqfqKSKqjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ueptXdwQhRA4UDWsxyLQD1Biv1at7C6A0+4ohTJQrV8=;
 b=r0qdOaOMZUwVBwJaZErYbs/o7vdP4Euc5tdWvDXYrRtadN+QAY4+OdUse+hdVeYpAWC+8G3lMBl+EriRQTulotpzpFRzj7m8sTZLeImIrF8WVbYp5R9EBVl5z1gPWLiYVnb90q8k2/+DvKRR3u4reHijQv2oK792VcRw0EEA5sJSRzlacpnWbJmHR9vvVY121M8PDQC/B732zJKYKDevWHqS2hFrHQQNGYcoh9jYKY/5KBA5E12pZmWJIWL64Fe+LmkF30/8CJsq6SAJ5mPlh0JtwutORs1NCJjv6SSSm4CMjVLJdYwlWAknsvgrruvQ+Hk0iBVantlUt/FI2GOrYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ueptXdwQhRA4UDWsxyLQD1Biv1at7C6A0+4ohTJQrV8=;
 b=BAfLFVtQ7InOwAijaKSQr9ynCwhwPrNXYzaiEL3mcsQTm5gyh/x5NdLheDlK7TLRrXEfwXlxTq1bSgY6XgFO5I3YMehS/8fT9q/vRIH7lN4f/eEWUOkYDmFxcCtK4rr7jM/kTmggoOMs9JkCAOMaMxr/qBUEK/ERSsRtLiutAVI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA6PR04MB820133.namprd04.prod.outlook.com (2603:10b6:208:5eb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:56:33 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:56:33 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Dongjiang Zhu <zhudongjiang@fygo.io>,
	Mark Korenberg <socketpair@gmail.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v3 0/4] btrfs-progs: zoned: detect and repair FS with exhausted active zones
Date: Mon, 30 Nov 2026 11:56:13 +0100
Message-ID: <20261130105617.1297578-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0360.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f4::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA6PR04MB820133:EE_
X-MS-Office365-Filtering-Correlation-Id: 0dc65024-bb0d-4971-8ec2-08df4ed098c4
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|1800799024|10070799003|366016|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 IlqJs/q/CoYJXbSBBoaUfX7wMdxhUyFDdV1Uscooxnun7I4h1TQ3rNJB9MSzk7YtDD+zMpY23O10VmCxZP/vugm0tPPXEy58AaVv3ZVIE9sK5NWnOMtfPhLlNp6BuZbKOZGAdFu4uYrZ0H32EG6r3WtkTSkGUJirj6e6XmFbeDJ/5gYSpRRsVxFPnRPIZn9EOV6qSrklDwZDGf4n96LHRmikKUc6uPkLMIiwi/4wAhMVMUcLowZdoildwOacETdLc561DJH7m3hVxiz483iz9ANiVN9th9qbRScogTpP2Q4nLRBdEMoaOXwU/ansdZKfDERJX+DnGNrfb25q7KEwbzNleezj8Evu0Tck0dXxiYeqDefqsJ0LGzRGrwWiUemAN1sqE2KCCkcpwxoE1+EKJ7IAKZIFSIQgvnLLsyRkMb4TNAKhZHcGoimRgWVHn444NttgArhhm3mEKBlmj+ZYOGBH754CDj02hq5Cn5aq5by3b9KvyJoboTkCWatAWuIAugz+UXZEwqbaLo1AiN3i4nXgV9eUuQhWrt9wk+FE3lCNAxLG/e2REdWWfzYTq/Hep0KZTCokkWc9a2DrolnnM8Xqu7fXRUGphx25DYU5yEAgTy6iwnJTBu3zfhM6bCaVxtthog0jBfcZ1DDilh7cmNgr6k+B4wLuePKTN7Vd/z0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?Kaflqvnas0f61Jro83XwSMRzztydYwvWvWifjwlb9ATfG902LFkwRBltBtWh?=
 =?us-ascii?Q?xUCJKml29JFiX2tn3zPCi6HAEP5jFWbZzE48BfezymJmIPz+9FmOJl4omRSt?=
 =?us-ascii?Q?Jkf5yYEYGWDN9ZnhJD6PoNbxesRGuBO83P/p0brZ3XIO+HVPMSfWrQlBjczo?=
 =?us-ascii?Q?MEHhKTZx/mALvZWgYZCBMx4d4/YXty3EJbCMIIXGMyk4T2uhfUxzH1DhAlw2?=
 =?us-ascii?Q?go65FT/dccI6VX/svgGbpiI1dP8to/URzIPHX87z0hGEEjAWLPVkZIVWN1Xa?=
 =?us-ascii?Q?QAoXhCoond3wGb6HxMD2wq1dLmHmMKG6tlkpaeE96OHFHgxsCGUeb4gWV/lV?=
 =?us-ascii?Q?x0LjK2daz7wwRBddOZoAjmR2m1DiA6mbWwNjTI8P91XzwAiyNlQpMLixZxJj?=
 =?us-ascii?Q?qx5GTPTF2Q7aVRTGfD1f6o5ME3CWuS/kGtaF8iApFZNQcZDQcBnsmetw9Cwu?=
 =?us-ascii?Q?pWh7reLdpeUJ+n7pqkSYkNsUBEyNHCdXspOK9xgxBRt9nITBENypYDbZOOLe?=
 =?us-ascii?Q?4Cn3AMbpBAcAEGQ32L/SBuwOmovo0m1ctbKFA35KRQMdzz64eAtpL4GSIp3p?=
 =?us-ascii?Q?Zo7WfdXGrs5qSoNpKWIMOm9f7f/SlpwXVBAtmjxYN5D4qwBFS87TbzRvigwa?=
 =?us-ascii?Q?QBzQS7AdZALfNJbKH/cPefqqLXyv2SP7YGnnfy2sasQPdhQ0z8E9F+SeXqwW?=
 =?us-ascii?Q?1egUHO8JSDRN1pgo03ecqpn3VNe1QH9e4U0CKWAYf2zCxFqP9HLN9asVJgC7?=
 =?us-ascii?Q?7XYEWzxVNsugeS+f5B+3mhRIpFXX//VspZcK0HpQp41EVN5lkAP+kSGau8JD?=
 =?us-ascii?Q?Ksnpc5neNZSRmJozGO2ytDGOh9yya8rU+gRzhUU8d/6brpm4/duIz8L9DHfV?=
 =?us-ascii?Q?k8jBHhmI9c8TU2gMm+qvp6yIYJflq3Po4S+GYOQbzlKk5CQFbCagfCEqCJNw?=
 =?us-ascii?Q?5YPb65GSxAiN19cwMELCZF+Mx4m7uLVlO+WZWrtwd+taII2QOyqYtvabCZUn?=
 =?us-ascii?Q?Yd7NC/ZPGAoUnMeP0g19K74Se2dfjq2JrcIsgYa5N7x6cEA10n7td6fjDbln?=
 =?us-ascii?Q?SyVphi579+/MlTl6sMuo/M0lTdKEX8dmgeT3MBIrS9064a54ATwm1OCRNi3K?=
 =?us-ascii?Q?Atk7PZZ+PfZ/9aDrWfd2cQh/R6w06D2ZtFttSwAxBLSAGWujwRijoh5RaqBP?=
 =?us-ascii?Q?lqEP59sRSX4GitlyYqXoilE8BamuwhiQE2ZR9feq6NT395F0lv8bHiTwsA4Z?=
 =?us-ascii?Q?92ihIq8XD47dHyvJMzzK1qq8EGIxSjhRs2macHoM1mNhGqNWFa3Kmlg6FkXs?=
 =?us-ascii?Q?u1IY7sDQN8fJaS1ZLb83hMemCk27WoXbTYX8TcqvtUFLkRkpOdM+OdjZXzjH?=
 =?us-ascii?Q?RmpwIsp6ZpOQUeIcYOkxYVBCSAQ8xGAvjeSfPqDGRF7p6Xw1/auuP+dqoYFj?=
 =?us-ascii?Q?lx1TtfkSxk86yd2YEM4i1COe05u2vF9O8JWUkWI9j8ZAP1aSAqTphhB4/CVF?=
 =?us-ascii?Q?5FY+oj4SG1Mt/z6EWiZlT281mB/J4PM1w4AVn92rvUjO3CXifPFtGc5rgZr+?=
 =?us-ascii?Q?acteCBYz05c6vvUUlEFd6SCeW4G94tUcrr7+B+cp3qeePeHWc5n+/xSH0s41?=
 =?us-ascii?Q?2Viy17hIFmVUVg6WGyDOo4QW3DM2DKmak7DBIRrAHIjnsfyE5WD5KahWKm7N?=
 =?us-ascii?Q?N8H1euOmjQ3C6d3m5kAH3EaQ93sZIijb8Znvc4alH6ntaXnhSfoi7yF1aRAx?=
 =?us-ascii?Q?75w6oXJIisAl8/S8PdeYNzcq8KJ0A88WPNNvEu3d5Url7It5TtPYV1+Hj4z6?=
X-MS-Exchange-AntiSpam-MessageData-1: 8CGGKa2ZETvCOS7u+EL0ayoN2WjKQLcHA4k=
X-Exchange-RoutingPolicyChecked:
	SwiwewRUX/M8RJkrAGzullaogUz8KaYYLqi7zggnzY49sJRLOPMNdUp/mUsNJc6Rn2AqvMxeA1Xnfr6JChvRjuGMp+3uJI+LWw7O2DoxgvbOvTisK5RV/cnr6mF8PRei4vF6w7S5HN22HTRJAtsFXPIML1DJ3HHLw0LlogQfmSOkc8TaZIvOJZPVlNaBlUejkJNKTnr3O12zPqWFiy3G+iImS6ns3ylSN/ncmPg/cz0cIxFQXeuDE9BYR8USmhRPkDtzMpVZBxyopM7gJJ4FDH82nKzgwMG5J9siwLRlUos4G4EiFBz1swq5N4+cjO47qJq1LZlS/F4u6a9/EA+Riw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	P+JP1ZD6YjIbAQkpJHmDhDBtd1Qu8TPCQoWdtZvVwV79w30vX/WWJgucqOww070Z5I4QwXgMun7PX3aRQR1Fmwq0M1s/J9Qe4qs0hhTtDXefSplrxhPz8QQdfnQEWtgPckDo8ft2p49ZxCn6EqxusaH2NplSntjTJ9yelREFkeTIrio2LdNA766NOzatvICBl1UEu9wCP4g0ixPbmfYrcQQFhAVSmbbzruPKwJhZHnSQfGSHeye/j70/ObO6B9z2Q7E+ozilyEqxS3QAeAZ6ehwTrFHZt345xBJlerLgxjo6WxnsGLDa1Vy3nDiUafuqElCOnU3KAhzLYCtnT354RhRRBwx6i0RlFiVTM6F4wxQayX/bHD1LbK2UZV33iAhot8k3QOMX87qGeEUTIjmAM4nuB2S9o1FE0DVvi9R5hzwsFRjvcmn2EGMApXNR2KbR1OF2UMDMoUdWu2STa1eVoz2jjawou2F2wKXrJxxvgwPHvv+Vib3rkvgSc0tJtuVqWlZphLX/lSvS3W77FlYDCOt5YtVKeWrr1xmkvNqy9/2dOwNVN3rtWCWnEW3WHT+RmqKEpubee/vwhBGBANSkm5weMF+0gS6P3VA6kvcCECzz90jlnhVWjomtIrQiTz7I
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dc65024-bb0d-4971-8ec2-08df4ed098c4
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:56:33.5546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6LrqRE9WIa6bTp89assRQK2JDStZSDDg1oiiHOS5HODmv7NfcaFQiNflp3XWqh4slx5VHW9f4w6WECfK8HPluGY4QEUeDB1KD+285xvX6JI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR04MB820133

Detect and repair a filesystem with exhausted active zones in fsck.
While we're at it, also add a patch to use the "new" cached zone reports
that landed in Kernel 6.19 in progs.

Changes to v2:
- Bail out early if active zone tracking is disabled
- make code style more consistent

Changes to v1:
- Add Reviews
- Fix max_active_zone brainfart
- Increment active_zones_left when finishing a zone

Johannes Thumshirn (4):
  btrfs-progs: zoned: use cached zone reports if available
  btrfs-progs: zoned: add btrfs_finish_dev_zone()
  btrfs-progs: zoned: add btrfs_get_max_active_zones()
  btrfs-progs: check: detect and repair exhausted zoned active zones

 check/main.c          | 193 ++++++++++++++++++++++++++++++++++++++++++
 kernel-shared/zoned.c |  79 ++++++++++++++++-
 kernel-shared/zoned.h |   7 ++
 3 files changed, 275 insertions(+), 4 deletions(-)

--
2.56.1

