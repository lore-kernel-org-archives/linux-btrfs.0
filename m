Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448730;
	b=TY80EXqwZ/0S1oHZprOp5DviN38eII4Gv5+eQO5ne0xzEgCmFtf/JbQ7UevHB3s4Cb+D
	 Q7aZvtkadChvuLOzZXiBSqJ+jogj4PWeOOsR2yc6+XXHrQizbqwSfWPy9Hd0q8m9DLtlW
	 eFdMTVouS3BEvdQozKsUT7jOLFr1UO/HjtIKvrlANnLUGuJZi7fpHMOZyWcXawTePgIS/
	 ih5b9ODKF/UqSA2sc++WMvYYNVDIkP/hRo5m360ixyb3hGJ4fjIEk6Me8vWzMloZkIszm
	 Vg1ZFyqSTy4HgsJA2W0fNojb0BfQWGb2KJAwiVVfaf9HhGqVm0QzwkxC/9Dl+HIq8Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448730;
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
	bh=glVH45jStVDYTYGaswOcY26LIXsPR2n2WBWo0f6X3is=;
	b=CZ91H07OwVQY1xvh4qpxkvNt2OPZxMK+JopnPI0H8AebBtggr73Ck1MLO6gfD09PqsjG
	 iBazBQu33wT3KInNOBa/aLFgxzerOmZM2wSOQKVCAyb7CXxb4dJ4M14lG+QD6ZMNTX1IK
	 fuE63P5CVbMtfuz+0CqlfZ34YQio0K621I3gnlrZ9lf3ofHTdnXIjtKKT10UnYsxpi+do
	 IAfN8dht2pG0q8FQzIIpL94ESNSsU7UM3CffUyDRg10nFtQ1/calrQyB/ISj4sasrMNup
	 iw+TsQUGfsR/wzu06IRNJ/H0TTH9CuwqW+r2vOMjZQ1bBZIOHtT/O9zGXVseiFvZA0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XXDXM0Kc;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=dAI517BC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E64606A32C
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 19:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E64606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XXDXM0Kc;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=dAI517BC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797448730; x=1828984730;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=pHSoIa3LcGlQjFkz6i9uq0imCgmIDkkTiTioMN6YSQM=;
  b=XXDXM0Kct5LkQLolGU8u7tLxvnh/N+u0JT07AWYbS50Oie5ktEOg+uQN
   dEhD7hGrvkIruwRzR0JvQ1cpT1VN+GXMHs7QIljsbLt9FkOU/xAHyHsTg
   qab4ji9p3yeRxb7+5Q0Y4NZ+vk3qgSfV0XoIHBl8xptAJ4tK6ZlANnM6r
   v9jS8B7McmNYlZSl3fJ8rgQX2T7S9y0psc7Qtt4vA+KUr90sW8CWClHnx
   rVQUcezrACoPr0hnJYVrcyoxi11l8IonvapVNvr/Ohc3nIeN0GcmEaSnd
   xlzEkuq4vKFwFb/jUPreQzYlsEM0z58aHnzLg5usntErk38ZJFT60Pi6B
   Q==;
X-CSE-ConnectionGUID: C4AWkVbmTKi9Pzz2//Cr2Q==
X-CSE-MsgGUID: VRVh2/cjT5OMgbyVboR6Nw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="163506647"
Received: from mail-southcentralusazon11012033.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.33])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 17 Dec 2026 03:18:43 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v8plr5ZhVJ1yjtm5nDKqYp+AWyCGGX1O8mYEx4F3caiaRU98elhAtPo56Cf5PgPA169wZa16ZoWKxA8YXuX9BJ4eYGlCECvJVTKhBrW5ZA6scmbZUD15KroGMQIok5G7giXtjlk9cGrT4gX2XmIthiFjpUUbUbAX5IyRXuWcPjBKIcQtHrhd57icgUr+sClbQgNTNq3MpLuZaj9oVq+zZuUami355/ZVvDf8Okgu89HwrBpM2FT8mF5+ltfiuv3OSMs3As4MgeUBs97CyNCuSW/5IIv1TC4BNYC52ZzYsIvoLE/1fJb856BjIJc5AhzjararhR08gRF3nUUZSXftEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=glVH45jStVDYTYGaswOcY26LIXsPR2n2WBWo0f6X3is=;
 b=susZBcL46ZebRAjEf6jl1v/1qwfXhZqbkJPTIDRRevwmkobwH+8lHnafN+A5gNrrHYt3kqEuMilEUnv302na9scMy7SUGzcSyh1oVEallrDEEH5l154+eaiZao5Y1XZmNMARZe1z9uKnVFAMc1pI7iJN8vaVZDejvLGADtGeVShjcd6+m/Tar6Vu5OakpUimxytUnJ1s/KKG2f9q2uc4t1ZHlMXNQw5Xl6titXVirZpbI7weYRfghnJjhiOCzwWGRB7JgOg53B6PLXsgj3OjwZX9ZRRnlh0udcwWCzNEuYTOIHGVWW39hISgLOOXuqZ5uUzQZDX48gLsZBG0VwyBVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=glVH45jStVDYTYGaswOcY26LIXsPR2n2WBWo0f6X3is=;
 b=dAI517BCab7EBzlwPesaTKSH0JR99czMwJmp/5MEiWuG5M1lkXUuCb1EoGathO3RoEkls1Ane+FXojFGBGnCuV6tNO71B0+2WMjrvF/1JhGJqmjZzB5NeQZTk8Vy9JZAKyBNHSNOe8+9do8L41q4JEpGXlDWjbIsN7gptep17m4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by PH8PR04MB994108.namprd04.prod.outlook.com (2603:10b6:510:70b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:18:41 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 19:18:41 +0000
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
Subject: [PATCH v3] btrfs: fix circular dependency between cleaner and delayed iputs
Date: Wed, 16 Dec 2026 20:18:22 +0100
Message-ID: <20261216191822.1765189-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P190CA0031.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::6) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|PH8PR04MB994108:EE_
X-MS-Office365-Filtering-Correlation-Id: 9817699e-2f84-4343-e00a-08df5ba964df
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|19092799006|23010399003|366016|376014|56012099006|11063799006|18002099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 VdcAJ1t83tEDeL0+6ZvEyAX2uOJ15Rg47P3Ydb8oSGO+ld418VCw//EfGcShVBREPiZQfx6kml0pXNJVVnQSJSsE8T+n7Pg4Nj2Brs/BvmGl4NO1IA41onKQyMUJMzs58asyuvKkd3adoBXwBnDSCliNvJOX29ypgIeHa9UzG6nO/2THYHiArvcyrzH+PvtlWdUfMcxcED7Dc3fVf0YfpVWYeUbIIKP50ANGzFPKqHrDTte6DgJgxZ58ujoUEgwVDkKApWswqFVgEaTE4rSqiLJqv1UrhgDULcRytj9WCZSfRWZ87GdsAflrTVGkjuKPD+E8WHuIvmxLhARTQWtRfiV2Lwp7i7HaP7bLvaKSV31OE93qMaRqtISma6usGkWFCKULhbl1nxPV6ycdi1monhyy+Z8HBu8RxUlx2Z8/lOtwCAiNS+QphIG5Vvx0ngn3nmh4kiIjtUvTIzdd7nk5FvUNxdTfmv7X2L44LIc+ytnCXJhr4Ts+FuApsIRFVIQoQcOQ2U04QAuUaYSFmueXWp5SvskxABpodLG66rIKSvdV/9CZkz4rbIeHSxRlrBi4VZKXYQ4YjYnT7BOF4lg8BAG7B1aH8i0yaKgqz7IFv4r97OiM5HqJBfA8nH3nFnRStgudmwVRpnmJy634ruAaoCbUyYmKnvinjnBTnTsyjmg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(19092799006)(23010399003)(366016)(376014)(56012099006)(11063799006)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?WRr6pJfZGM32IsG9UqlgzD29lYHChcEVJl88nWfblSQCXrVeB4u/mh6VvtQT?=
 =?us-ascii?Q?pSweeEndBjhvms/MsTXRqC7SbF4Cl52vmvQ9ICWb5U4WxRaQQYfXSgJl8YU9?=
 =?us-ascii?Q?wFA+72qLVfk6EdMGVw4qGn00JlC0SYYgYYv9SxQrfJNnRIc//UuJgHggGAWE?=
 =?us-ascii?Q?50O1+ou+rEwZ5SRxGNJYML9EMHKCxp88F2tC7eUccM5NMXUMaTxpnH9O5nd6?=
 =?us-ascii?Q?4cHvbW+A1KifmUbMX8m8hdqts9TYBXQEb5fs57RWyDU5EGFhXJLgBU4CkeyU?=
 =?us-ascii?Q?GC3jioZkunNegY8WN5lRJz7TDBkKEtnJE7PpgN+G2UCZA0iKMQ0cvfJLADGl?=
 =?us-ascii?Q?ewYU9IaTCHdgOSmGp1kpWS7TV1sjj304IdwARKO5H/rbRk+Z4nIrWcERmKGo?=
 =?us-ascii?Q?hU7nczgz7NdU151nvRU8KdRKCE2hbzhug2b7lV6mCV7xWtmpoE8af7u+lheA?=
 =?us-ascii?Q?E2nKc6pB2isN9fcrEwxAsCvddFoZy2iHnxC51xmG/Z4LmOyyAHvRv8C8e0NE?=
 =?us-ascii?Q?GLmUSTXiRjYhGRAOC5cScnJhOZJoINZQbrEmsKhXBMYWT6z0gK2ZfXYnCgSX?=
 =?us-ascii?Q?EASwG+m94rRdTCfdqFliNy1adj5NMQHsm5k+n0kKAO8yr4j0nb2467PI4IsH?=
 =?us-ascii?Q?WiNlnI2wkNhGf6O5VuFBoQDDsSkX5cr9odwhULN5AemgAbFk5e85ZiYvlLc5?=
 =?us-ascii?Q?F1G37k9ZHlAHdgEefz0EkL2HLAMpniBWNCMjyD7kCyoLBhrHJNn/Q82TSdr9?=
 =?us-ascii?Q?QuiW1Y7Bjj+Gj+ssQGGC/n5B1r4k37mCnWaksDR9M6Jm/NTCak4op0/7eai2?=
 =?us-ascii?Q?KagYawzj7jOQ91F6OLPoa/2V32ix9ZuJ+TPAT/L7wU0qZ6/ZHDERTTNqyIN0?=
 =?us-ascii?Q?TNdg5usVbDqZd6ctM4V8No8zjo5eMIjrkbyOTksGwRa7xzMX5y1oYEvqTIvh?=
 =?us-ascii?Q?MSStA6tgNGx/2o7A6KtUkev+SM2+O+TCl4F5g4n3eCRFI6HDTugFjw+hT2yu?=
 =?us-ascii?Q?fJTwM+mavA+dsXnFEf8hhGBZvPykJ50F8iz4L7rgup8fqoolkl0AcIpnmTSL?=
 =?us-ascii?Q?PmJ07qdR7OhX7gstTt5QnUQrCsibTuImEdfIz1SgazVF8nAVktSIiD7dQw6A?=
 =?us-ascii?Q?Di/WOEBJrKfY9P4mcHOiZLgPFbcFUv50+bH0VVCVH8J9FyxqzkUAK87dke0Q?=
 =?us-ascii?Q?HAmJJoZkhwBmBTOElk52MlAMcCHgTDwAvWULx4zluGKUDqc8pEdQCAvJVEYT?=
 =?us-ascii?Q?cl+UTriVj+ZDGMEecxokUnkbsgT5og+ZsEBpHCX3mwF641q0cpnhuH+6MUMN?=
 =?us-ascii?Q?QszGdq2t+s3yjg+jSpncy1bDj0PHBAVztshIpwcmLjegM+cHOAGGnrOE7e/s?=
 =?us-ascii?Q?KSzE3F79OH2VmMP0mFKH/aFCcfrv/5zRbjXoHcKA0OPggtOKWk/6VOmNbre8?=
 =?us-ascii?Q?KKpZg2FkvwHr9Eab8wgGnBkQvmiZQgjMwLs1nB5aBnYVzbW68B5nxN4vs3r7?=
 =?us-ascii?Q?nOoCgBPCtBwN04XXBKaOmKPMXF6qTavhCOTBSD0KgqCdfZGlDwltYOGt+U43?=
 =?us-ascii?Q?2b/diwshj+DfY5xBKm0QSkm6rNEmRcl4vogaSeT99w76Sh9Z7HJGhN8G64a0?=
 =?us-ascii?Q?bwbpFYhNL6vtYkjHfs0r89hGWXgPZOuJnrgkq+wKeE3CoQ/kQstpi7kEzfLS?=
 =?us-ascii?Q?EFeGm+VQX+egt8nSaCGkMlNuze00942TXZ5rx5guc9ZSP9KbWYSPK2tnTUEk?=
 =?us-ascii?Q?RwqECckGtuFVgoQJPfLL7VeozNSJK83+Q6NE1aeKrVCG0qSMgJyTiuqVMZJu?=
X-MS-Exchange-AntiSpam-MessageData-1: 3Oo7K8UBszSDMma73dLNPKJg6hQZcI7/MMo=
X-Exchange-RoutingPolicyChecked:
	Itf2dF0ChuOa9CgrM9SI/9G8Zby8Bs9WoJEWYh26yZmh+6Mksi0hPpEtHaGcTzI1A1Bkkd9WpxbOyzv9S4Y0ndHsFf/fGlkTSq+FsPxIQ51PCSicExSnDMt22DRJr+c+OpTdyBQaIqRa/pF3wy966JIEjjVdnOSmhkWH0VP0M8gGm73Qxy0ft7tT8qhBAfZNXLlD1hPUa+DnkDr5UzYWaG/kx0uDiCrxz1FcBKzGh2xrK2WHfiq/FYAcsEIcolzIMyW4oPHQfV4zx7svQyFwhuKW2TdhMVrphyEuH3EwZ+FepPyqD9JFLXwSii/lK75MEuW/5HZJccsAy4VTO61zeA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	+rALdgGFY8i/0X0mPRSQ5ERo3tPIxSFAb0heyT8ck8jWxUnDLIKZ7JdcTfOLI8sF57zKJGk/w3NoyVBJpAUdFWnXKRlRjJw3EVdbvq/+C3Y86vkUfm5O/+s4moB1XKD5QPY1wB5YUcus2zG5fKeFO4wHgOw9Mrm9CPf9028id+vcmjZdGRTddOICnevwTLTDM+ZpgIwLJOYI6HdR7jamDZLdphAyrSMSRjdZVcdierLrdKBc44d0sJgBMoRS1CrMOjhmy/qXLFiRc/klY2O2xTDgj78Wn7Czw1GGd1edzvb3BNs9fQDa3RrkUMSFjRbom/t5SHUdUZ3X/n4+MiIefBARefCSeCOeaiZpz9ZD6w7Yd6/iaeDE4tSO6i0wjQ6t97EsKdswcGBxHrvYfSDWQ30NXW8P6kfwIEZdVyJh+4zJIcckMGW91XQF4Wp4jSZDZNJX2OJhzflcPKw6TYJW76O4EM5H2K3U707sbll3HHgDrnpY4SUYBq6aQ71xO8e7qH9IgIYWv8JIyNLL5anj54qGaZglFjFqqPJpjO+XLcpDmtuqrpU8eyiuRxVV+BjsZlXojVSB27N0+2ssNc/GwzqfAWhCe3xIQlap9iITLzJXsTxKGYsoV/dbWS0X0UG5
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9817699e-2f84-4343-e00a-08df5ba964df
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:18:41.2015
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i4ehuYUcRqn0KrpLeQ+WU/OYqOzpsFTMCokU0JWfUMval2g3twBHNnzZQeWj3Nvb40xrP+ey2OIMs8+lKF78K52/7EiAVSEIBBQ6UvefJQU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB994108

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
that moment is enough; iputs run by other tasks free their space later and
the reclaim loop goes on with the next flush states. Waiting can also loop
forever if new delayed iputs keep coming in.

Suggested-by: Filipe Manana <fdmanana@suse.com>
Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a waitqueue")
Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
Changes to v2:
- Only remove btrfs_wait_on_delayed_iputs()

 fs/btrfs/space-info.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0c65..d726f5c6aa81 100644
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
-- 
2.56.1

