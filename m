Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814524;
	b=1nGeo//Sn/0rAH9NgMBMwHZg/Qsafokt9x/kFN7sK0PLk+EyAWGznEmGvfiAZKBUOdD5
	 g4Y8rrQMa50vXldcmz802NL51kLrsZ1jLXh3yJX06tzVf+zNnPLItk2eY3bGjjx5WOS6e
	 35fB2fBBhk/jamak0W15E9Xq6aSi2sGOuN7fkc14lWYkbzwsyLreDtzGzcc6JuU5f8m3k
	 /MHgoGU2xAlyGzdsJfxJVrLhDFjmUcgCvoUfNY61psmihA/y++FXpwJJ7DEqQwoRiLzSQ
	 KcEOsuBiXP1bQUrgpeqhhZyLhfEocIsRx6RzVuAJ/HI8Q+eIt1EljHM9rzk1bN5jDmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814524;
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
	bh=eyP3nW05GSjS8fNz2Ic+ui1GBaIbXKBGG56bngwvjaM=;
	b=OQNrR2NYFeovfz437L6oNLuocC35IWKcYLglIW2lALZpyc55TD7fpxhzAv2praaT8MSN
	 0OHNKKoovuzgczmJ/gwHKeAIb8pwOJCe4d2aiyS1EJhSirI2VDWrhX76IxSVUr93++RjQ
	 tySUJamOLYmeUf+S7JdVcdfnm6x07xd4MRjShLohAwxAHEoYDEDvVq3gdK6cYz7R22sE4
	 PFI1+XdaSq+eg2AkUInOvH/FoLqxdBwUzE+adwm0xerHy14+dXjcT/QRl8nzdNjVRAnws
	 eQPdYC0bjODfn6ynWKWC7WEOrxpO6aWXbMwxJzY2DgvdzoBckNbPvFbJHGbq9e3GIbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=OlVVb6TT;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IukKl83O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4F2606A31D;
	Wed,  9 Dec 2026 11:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=OlVVb6TT;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IukKl83O
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796814523; x=1828350523;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=IGC22HyI80AUiRrJph0zaGy6w54TcR+Hwrvc/P88FvI=;
  b=OlVVb6TT0ISPPkjnUJte+0aJY8N22i6yqo2RI/luJkC03hbhL2HqiiHn
   vtTNdVPhKQtkCJiCmxyyuZkE7o7PsB74nzRvT62yTwxB3JkbxNCE6H5Vi
   7nC4taR86ZarUftaIpCPsjYUPsgWL2NUqah7NZ1+XkNXNhIcDDQgdaNmF
   +S6wkR+JlqhTXdxv/Of0ikjju9AFdqPq53Yk5g5r97aRdHAeWzATrO34z
   2EOMbRxkfVozQDo2lVWfrnJ5ov2UPo0uT71/FVt4FVaHKijakxHUwvn8w
   lbbyhIDj2kA9I8ckP2Pwvjd0eaV+vRmR03//mAKtJPMH5bsKvLxdkQ2m/
   w==;
X-CSE-ConnectionGUID: mb0w4g/IQIqPiaez5EaQ9Q==
X-CSE-MsgGUID: Ix3I07yoRfOZDpvlYmcYbQ==
X-IronPort-AV: E=Sophos;i="6.29,87,1794844800"; 
   d="scan'208";a="162844100"
Received: from mail-westcentralusazon11010048.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.48])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 19:08:42 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vOSKW4ShkMuEz75UBx9cRrLNkm9q03INLmwh5UWFlHDzZwGVkvpSRegRcHxRIb8nNQt0XSnBFoq0jucqtCRwpJYsnry4TDb71VddvTlZ8AOPKBZMc9qa8a7KHiJY3CFdvMPB9WuzmvG4wlFM91R9ZODym3SKDxpc1Gh7AuScNqQCjRrCrxD2976olBwNeqOjqORJXvh3CiSYSu59WsTekDU5uoE8NBKP9XtY/hAI8BaAI2b0sFRywYlSqFv8Jg55HcNbu/I6nSEHUXLbjKhCENszQwRXSTUS+vXmQt7VpJtV2xN59xAnSrqPJHE4zl/OmA0yPfgIaE/2NVlR4hJY4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eyP3nW05GSjS8fNz2Ic+ui1GBaIbXKBGG56bngwvjaM=;
 b=jPpxAYlRtReP+zCINy1/lEJixoYd5Q5vVbt2Ts4jQiZdXMc0XciC4fAIG8tdgCX2YLwc4fwo/Fm2bKhs5zPeFeyxSZ165bHat3wNVvLhSGrlOKPyQ7BDnTlntKzqHlcXCEgKp3/vwLc0CL3q18wq72cecabpR7vcjjvEfxrKInpc0n35ZH0gjTa/gIdtJfLjq7hDm+mjiDBgetSDUdzsFtNwpG8O9hlbsKmtC751GYsJVq/VglBnooGirbA5LIyuD+pnr9vLNdqGigG7FqZFqvI/bEVUbsKzVsilEJ6zLAV/sJGHkDVugyLO7WTVf62Fs8OGJGqAmCc1AlbjDq3jXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eyP3nW05GSjS8fNz2Ic+ui1GBaIbXKBGG56bngwvjaM=;
 b=IukKl83Ok6GnV5F9F69ohD8BO8rgbuAlI0aWeiiJl/MibGN8tXBakpzyIhSw9S23lvMKl9R91p1qU5TmTKJWI5GXRTLlAjuglGUBJQVy9yG2Md+SSXwMh7iHN/GTfhJLMac3+LSv+0MSwqoZac+JnxnQENY1LAUKybWrdIQZqp4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DSVPR04MB423746.namprd04.prod.outlook.com (2603:10b6:8:37a::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:08:41 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:08:41 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: zoned: fix double zone finish scheduling detection after zone reset
Date: Wed,  9 Dec 2026 12:08:25 +0100
Message-ID: <20261209110825.3146631-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR5P281CA0010.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f2::11) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DSVPR04MB423746:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d74216d-6777-45ed-e55a-08df55e4c828
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|19092799006|10070799003|18002099003|10067099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|260925021911599003|260925022911599003|260925021311599003|11063799006|261028144727099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 QknwB/gkBN5kYhOSi7BIFukKTHT7W7N5Jgm6fDmqIpf76V/U3h3orEQwpsI4F5rL+ZN+OnF5dn1HlOXLVtIMh/p53O6JUo3KqPkLLtsd2dmWO8OHsjvedP/7REagWj8NlH47t33KZUZw273gz/n41AnFRS81EWp8D5/FPmtlfo7/dN3atJYiVu0DcwM5/imRAqhjEqPh3L1Lv1LXR7Iq1CosNkodxTlach95XBiWW+eb1UBOQMbdRgUZFQ228rT+DTXaU4Blmd52f74cBZrsz00cPUW8FCf79/P9+uTQTsNq3Nh6JiI1TKLXfem2OnGa0jJi45cWxlyiRi2zZNxausBgfWxD0M0DYOs52qVHG80nIAd64S0nKE1xp7vt/yNtvz8frmWuifsnUgnivlMJtkzZRc44H5NDMFVy5S3s4VBposy0XjlsQ4QOHb3apgreuWpFr9oEW/ZHV2iycPzvrO17wT+y874FXrFGFW6tbUy9G05aith7vo0IX/M3Qxl1nQySqgZpu8RoTlhYvZzHAOjxIovvODG0E/aHWvL9FFsURbM8BeJYoN9YKoadliVEzVLhrConhfEcFXVXwEwDjnGABbDsbtHyFV/snGHku1mlmt0EIKVGR8VH4el6uOPMBTBtyZCTj/Rbl71dwoXVyVpqdpHkvrqqo0dCl6JhTQg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(19092799006)(10070799003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(260925021911599003)(260925022911599003)(260925021311599003)(11063799006)(261028144727099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?O5Jk14rEXd+fc2z0PDCKW1VDw2QK1rzv8+YYvNaCPF/Sh3teKiZDf1JAEvYN?=
 =?us-ascii?Q?UU+G4knr9HT1MuwMNVVS6V36FCMoeyw+OUHh/VACEth53lrrSl/pSsvqg/2m?=
 =?us-ascii?Q?8l7h+Prs7eKDLs+FmS7dQ6yFFPG5/9KjLA5PDixaPezMhvT5Dr+136qB1Cg7?=
 =?us-ascii?Q?xR7zaelpj21z0u/ahz4Z8Jykl63T6NK+jAvfRFz+BuU7WJ/PPECqRZAH91dr?=
 =?us-ascii?Q?OjyufixGfI2ljzF79Lo+o2En9h2w5uTm41HnQTJGC0JTIIRrnjcQ9fhN+ay1?=
 =?us-ascii?Q?kJsmLODt27b6zX1c3VfTzf/gO+K1fGow91+C+D7gi77UxKR1WL78LStlGWOr?=
 =?us-ascii?Q?m1Ny/ABz/C/cC9h9IAIs8Fzw7eiADWSYvdysTQADnyEq5scppdOAIxYOzzMO?=
 =?us-ascii?Q?lRl3YzlkXaBNPcjOUllI/sJa7WMw9EUatNjV9b8Exm21olhVYc6u41wRwBD1?=
 =?us-ascii?Q?AFUsxmlCW4r0a2/afUY4HOQjj1rId2D07kHDdyVAOBbR35rhLopg1IQD4H+w?=
 =?us-ascii?Q?AC4b8AnciCXKhkM9+zxuA1nRUgP/xn9zFPnBPwcOeH+hysTRVAIKsb2CtwUL?=
 =?us-ascii?Q?aF3HRTMKZZ0aZXdt5Ztd3OPx8kD6/+RvkJvsF0KKZv+LES14wAVJWMX8ukcL?=
 =?us-ascii?Q?Nj+VnXaw8a84lB8gAEi8bWVMrg/ZZg+jlUlAPVZIfjk2qW7iUFy7C+EmXNGu?=
 =?us-ascii?Q?cUcMJjh6LruK3sqgBUXOluIEtzT8fFtjKuxuHhGfbBOtOsbx5qrNtviOdU1Y?=
 =?us-ascii?Q?thuYIN1KhXMYrPOudbWJrnmJiX0SxbAT0wkm5H2Qwezh7eUTnENA8Lyw6XFQ?=
 =?us-ascii?Q?gmNBQW1/bkShvgcL3gRcAoLODt90mjgauBSJM/E3kJBY9JWjaFX+GO0Szn5F?=
 =?us-ascii?Q?nr2vlQVa76D8shoh5k6q2H300sAIs6VQ75Gh7sKuMu/txXLV+8NaJX3C89V+?=
 =?us-ascii?Q?ZCunQgspO1O1damdoDD4iceDWvzD2CVnr0esFu52PjeJGUPAJ1/vrgcX1lwO?=
 =?us-ascii?Q?PrM+aX5wAyD5Xri79RNbbLQ4WeL+Npi6TKFYHkMMsq7HaxXjGYxZCXqgUodF?=
 =?us-ascii?Q?oWc9OmOWM3zJyxlxl5jAbo3X1RuNFmVJPRLzJ+/76nRxyYpbQYYR0iDETMpP?=
 =?us-ascii?Q?uamsMlaIJiE4rin+U1Uhh92cx1kbvllyVgpoQ5/UiRWcd+hCZIvU16MME/nI?=
 =?us-ascii?Q?ttfP+5P4IiKbQpoNjle6mB3d3WDEeN/jpMGqn7xNsomj9UsnQBcb8AV1eQxB?=
 =?us-ascii?Q?7WovmUGA4LrXYfrNVEZCSSJ0YNNwAIe8ermAfVcKreIXqZ35ldoRaq+imSFK?=
 =?us-ascii?Q?qRqJwkoJQXVrEi+xuMBU7/NcmOMYqhGjJsAWgGH10ejhOR3jmuXWEbN7owlO?=
 =?us-ascii?Q?cswKMjdYLaDdZybRaAvHl1AuJy8selT62iUBdTfp/rGsnkfNNCv4mlT5A31/?=
 =?us-ascii?Q?a4vxVGQDz+mxCDtllKeRLBa27HSB21d9EBTUpS/1XhP7mDHNLMk8QwaWfCjr?=
 =?us-ascii?Q?AiVfbZcSnUbGoMiZwhIZdQCTbB1ZlZ2d05M4OiSf2OUVD0rdyMyIdJZs2TUT?=
 =?us-ascii?Q?VctVmrgRYeR/1HqPY7tqv6hVw/p2I9P+5kQT6p6lP/sUejiVPJG7cxQIfenT?=
 =?us-ascii?Q?7jicAwEnvdvFnR1vCOgKUrt3uJFFjT6LI1V4Du8x8hXfH97/NS2s9QJ51KbA?=
 =?us-ascii?Q?9CdHiW/u5Hs1tam98gw5PWhKKE1oSn2q3t/MyPAnNIw1JIh7gLFB3CJENuf9?=
 =?us-ascii?Q?0QqUXFMZKpRn/pNHhVJRfAF9ERGdTQbsTKRt6DrR5D30fmw+Gg6H1cyj8djx?=
X-MS-Exchange-AntiSpam-MessageData-1: hTclc4N8El8oOp7kqPN3H2r9AtSd2aWTmfE=
X-Exchange-RoutingPolicyChecked:
	I7faZTPx85fRIhkVgAyiKUbxJmStexOpiEDduXifxDTJ3AqppNCMgdyq7u5VKTHWeKoOpBeU4tKoZND1/R2Q3W1X5hYRmb47GZk6YBUJCq8JMLP4qEiS4/XOLyVy9k70MWygnUY0JUOtcODMbOVHDJChsfCRChJ1bw0ksq0zRIpH6ysJuWmZFFPD5mEmnpste90kPVpjx+Evz1PVJy4vbwPjdsOgqs7TXWwdfcyJ8eDyN4CNVxw0Hxqo7lXtb2g+ImPF3Vn2+sJxUPaoSXL44oM6fMtxJGnBOZcULYpQpqlKVwfVNq7uKJYXfbbHgSLGog1jXsJiv86F5XQeREdnZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1gQ8hlTrG9oFUbqXO4y60m6XQPqhiNyV/yZV/x4SOy7bVEx1l9aJdN3XH8Qw3gfAJ07AveGa3FS3X3a7MLs0uoDoSZBen8UJxpr9yXzESQ6qm4uPgs1LNh5fIhiHdYi0NuBvb70xzd/dWpnCR+zcxLafF/q5ex0p0dsWbPudXD/22jTBFoXcXqn0kFekKkTq3SVCugtm2/da6kRvwe9ZEcDBJoOHwS8KJwyPpVIQ0IOzK3sjCdRnmhxJZReEBBCfePeFPZgTfjBbH32+1QlVscgRt19oc/6C45YMLCFns9rfx+gCCVYeqRbqAxGQnmQZAt/w+xD7cwstAkpMOrARm1CpM4ZpSBufWk5k+VjaYIqUkUxFeIySy9jRFaAENWi5YaFH0dlJMtJHG4kcOBAwcnAvWyJD5/gjob4PWeoZWrYAr/pjDX4iSisYe8cBg5BiuySo5t33rW5f6AWjsnCzSPe8t415TnEL7BrNi1r6BGMEEwI0Z+ulQjanmbj14XI86NxZuKgGFiHYbcdRP52YFM017ySA/Cw2t1U5cgn4CyVRMfdyiEBY/PzNvEZwBpMqWLj+kV/SfFyq6TCt/fscTJ7BpnG5EFHATqP5gL/dK5TZFuVplELCCLS6mNep224U
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d74216d-6777-45ed-e55a-08df55e4c828
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:08:41.1781
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SmmSkt6EB54c1XKeANplm+wbYRaVCv+DowUlvlIGjJBHhqVkTcSxj7ufbxgkdHDqrRpMYKL4+PaS7ZyGywQF9Oc4IlpC3ZoEzGlH0PRGHco=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR04MB423746

btrfs_schedule_zone_finish_bg() detects a double scheduling by checking
zone_finish_work.func, which is never cleared. Since block-groups are reset
and reused in place by btrfs_reset_unused_block_groups(), filling a reused
block-group again trips the check, the zone finish is skipped and the
block-group stays active:

  WARNING: fs/btrfs/zoned.c:2957 at btrfs_schedule_zone_finish_bg+0xf3/0x140
  BTRFS error (device vdb): double scheduling of bg 8321499136 zone finishing

Use last_eb as the marker instead and clear it once the zone finish work
has released it.

Fixes: 453a73c3069a ("btrfs: zoned: reclaim unused zone by zone resetting")
CC: stable@vger.kernel.org # 6.14+
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 fs/btrfs/zoned.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 22fe8c7613f5..3703450f9227 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2940,6 +2940,7 @@ static void btrfs_zone_finish_endio_workfn(struct work_struct *work)
 
 	wait_on_extent_buffer_writeback(bg->last_eb);
 	free_extent_buffer(bg->last_eb);
+	bg->last_eb = NULL;
 	ret = do_zone_finish(bg, true);
 	if (ret)
 		btrfs_handle_fs_error(bg->fs_info, ret,
@@ -2954,7 +2955,7 @@ void btrfs_schedule_zone_finish_bg(struct btrfs_block_group *bg,
 	    eb->start + eb->len * 2 <= bg->start + bg->zone_capacity)
 		return;
 
-	if (WARN_ON(bg->zone_finish_work.func == btrfs_zone_finish_endio_workfn)) {
+	if (WARN_ON(bg->last_eb)) {
 		btrfs_err(bg->fs_info, "double scheduling of bg %llu zone finishing",
 			  bg->start);
 		return;
-- 
2.56.1

