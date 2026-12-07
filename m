Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658992;
	b=Fs3n0z3liNZtRQSg3MHJQXazgUT2On6Ve4NaZwLDx0vDLM7p2Prp4LJrYqFZ+QelFoyz
	 5dEppcFyzDYFSselZ1qeIZ3b2MpTRdmVIqQfuE/X1lOWOe9KX4+JirnXgWkLRbxfZxDbW
	 /hXkYdMDfnILm2j99L776QwbnyxC7SZ6VBqL/QoWJKzszjH9yoz+t2/FhfTMzhWxf5jSX
	 OYkbM07frRLBliZDuNnWIRlZfLbiqOVLMKgtuZtGtJVXeuRgVh7vWZSFeVLX2u0UjGJZD
	 xeM+WY6fxR3q3OYgy9A6RSJ072v8bo//RW0C5kdzKMTPWPBND8ZkZh2kbS/4m0Mqtlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658992;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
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
	bh=MbCPrCprWdgzaw4KLT68oLJreQvaHDVvPihC3QeYEMY=;
	b=kXhP5AkDZNFZczN/mDP0D9ObxoKfj2tWsHVpZJtmga6jSNg6RkM/j2i/mQc6zJQbHdF1
	 vhJVrn4Tna/jBLX9mfmngoPwwY6YnUc7IINp5LXWgBnOEglOw0rqunK9ebhHXWbjyQgBX
	 xZqb4NLKuUx6cbzseZvh6EgaOe832y1lCifKJYPjVECDYEKJG1hMoWojJE91lta/pJK6A
	 JXiI4dsNRlsCMc4QxknAcIHD6qcmb5nSJRq1xeTuaKhO98D1r6HrqWKOJTKhgFJ+Ra5yz
	 ebP5q+/CJXpjtqrW9N3CPsck/Mqjby6WiR4pgZLUcRQWBC4nPW9C3AybNJOpsIp865w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Nam6lLjk;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=PHJVHJfH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92616606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 15:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92616606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Nam6lLjk;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=PHJVHJfH
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796658991; x=1828194991;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=wxySYOA66DA5/Lvi9ctPKVnk0To+6qc4O7rQz8LxOG4=;
  b=Nam6lLjkzBerasPCHCgOJTsb5yuYaW8lhqKK3VD9OLjWG0I5C/M4yc1b
   tOTTb9u8IQHBHrjRyVgPV8Y8miJrSptW2D7ZJYCcL0IftM8+NvbwsPnDX
   +LVu6Ysh6vCeaHNJuOIzy8bb3ZPuHOqQKQO59zRNCNmF0MxA5B7bjfaI8
   G+gKtXvY9/Rv5h+jxoeJrZ/ib8KFblgqgC6OcSDna4jWG71HFa4AvcERM
   RRrtY3gTEYZrbPze+JcKVE8sTbOsfapUkZRNqyqi++0Yl3XEw4P/INJoj
   eKPsKoJtSkePg5x4CE7cpdo0zEDxKEJh9AhGpun+Qw77mu3eyKHfB9Uom
   w==;
X-CSE-ConnectionGUID: Cg/WI+8ZTAGHrMvqfVplGA==
X-CSE-MsgGUID: Ck3pzaHwQ2i8zghrWTcOKQ==
X-IronPort-AV: E=Sophos;i="6.29,84,1794844800"; 
   d="scan'208";a="161708402"
Received: from mail-centralusazon11010066.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.66])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 23:56:30 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g76TwjrdEkzJXjv8vIwTirUBfzXNAIopBj28VpwlZRkiFmNNCfq60jt6NKaSMZG710MXh3yYGsMDWgRGXuZSnpwyIXbZGYRi6KnJBfkAdZ8mMCh9BX9p1Nn4bjujTsGsHY8Hhiy648LnnSS7Wkpc1/pSwLB/qh6yZK3YCEGWYxpWFui3bYsYA4pIDyms6ywjz00+blgxXHmitMnxS288eVwQvk3neAs+F8p9bL6QNGSJNyo9EQKhMCw0xLkO0cZQs4oG2o+RmiEkll6T9c43oHXsY6Oxh+Mw3ThD/vhBJN/6gBZGzbn/GDtUyr8oV3U7MK33gLJfMY0iuG8MrMVR1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MbCPrCprWdgzaw4KLT68oLJreQvaHDVvPihC3QeYEMY=;
 b=My5+6Rd2n9ngbDtLfgmDBawDAuqByfyHsU6W9x2/ec2Lvk43ag8UYPV4VaUciF51SrgJgLJLRNGqfaYv6TbPIPKVH/le0VW/AVIMEeXmEWOosezY4CCYv8qrSssjUPLv/B/ouyNmQNpl+TBH/YKsHw0AHY87wuparG6p5frIndj4pJJEiMl3IUJW2SwrmZ1Si5wuQrmSYkt0Z1YgfeJmwO9oFC626Bu5qfiClDoNFZaD1q8jWAOAVSzfJDANl7Htw2Rar/F/ggM5lv4JYcKkI2sMKH8ZZScMtfLtHd2PA7W/v6kfnefHnLy3xuZgZuNCPNbSGRMLWU8ruDswOenQvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MbCPrCprWdgzaw4KLT68oLJreQvaHDVvPihC3QeYEMY=;
 b=PHJVHJfHgj25xvxtl+h26AyhEnYRzl1Bs7sOQb0OnptvZlqOK6avAW2XBVR7CP9pYHoeB6fR/ITQmxmUaOeym2uoayWPKEpjjqUjmdyIg8m9ZuaKza8XRtRzYl6N44d96F+0jd/2qwFDRfWpOFpPqef6n5ie9UssxBl3F8JDQNg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by PH4PPF3F5F0128C.namprd04.prod.outlook.com (2603:10b6:518:1::e46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 7 Dec
 2026 15:56:28 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:56:28 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v2] btrfs: zoned: don't double unlock folios when cow_file_range fails
Date: Mon,  7 Dec 2026 16:56:06 +0100
Message-ID: <20261207155606.2837507-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0133.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9e::17) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|PH4PPF3F5F0128C:EE_
X-MS-Office365-Filtering-Correlation-Id: 71af0d40-caed-4e9d-7904-08df547aa781
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|10070799003|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|261028144727099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|56012099006|261021121427099003|261022105027099003|10067099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	kqsWWYZbMtQ8UUkskZ/opAN3IMm7JkgXshvHmdC6jByosqomXWDqsB2OWydBDWLDDhcEDOiEIJAQNYIPlJ8jvOYN3nfKsegk4WKO/8br68S/OH6GY1/seXFPig+xY7b3dgewmAt7cQRcB3suB/qBwqrYJM/SqmlTtTFygoxFII7gBJfkkigGSmWua9fZfFUeqPGKJ4s1MZBTMhqFyTbID/v2caIzQtMUkEFfQSFS/s69Z4inMrVmK1MCWbSncxMuS1NoZS0rHuW8HMwuaoumc0k0IElCY02pQqoyM1NxTBC6c8AEdhbz0LPu2F3O1Nchb5Fqv1IK12nQl6QGRk/hLoS8HgGcaUTf95PGgK+fwEdzQnoTzx++UUFo+PVIX+AVqPSvIWpqZXRIAxt/yNpdRk7VoAF8Nmm6f1wR/WcndAPiqc5w4BpXrBDVXEc/k7M3YmlYICnEdhnwrMQ75QtVjNVnhOobKp1A218bIuM8ubtKxBCFr/a8uOatg8eRDJFS8yWMrJT3rU6lsizJEc2lq7Hgum5USe3za9fpPUxJlnsfLsmsJk+ku5F+wo6xrktoB6JD57G+1dMdkZtYfBzegV6ZPpgU3TfM/vtTtkOySFLTmeKidBFG0EaRVccicTSvSBxgUIMjqqFt3OhV1i0pWpWTPpRRnUgtonosn07CHWc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(56012099006)(261021121427099003)(261022105027099003)(10067099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wxvdVHiNxzdMOncjlmtLlKQXBcFWmV8P/mpNZvAeopO9gTf0o+6K1f1lIoVt?=
 =?us-ascii?Q?1LD/47FBKJ5UXdNdjGlF2qiUW+7DWCx7Ljha20mH5bJGAKxWNfjic/JPvBBl?=
 =?us-ascii?Q?bsOo0cHThqX5Uw3XNJ/X8ThdgbdaET69unJ2E3qMPMBeLYPczzJeXe7GRCSg?=
 =?us-ascii?Q?Ce39wgHZMvKqKUrtbnSTm8ZrseGUPGuXFOIyJymi2eSc52fw8bGdksZfW7Zq?=
 =?us-ascii?Q?mQmFmyVW3qyYwsixgABAVaksplr7ni0VRtbjXCII5xX2JjEBp/uZKxX9PWcR?=
 =?us-ascii?Q?IC3m32Fwp0yW1Iv1I3RyiNQEcrZe9O6hOEEoG1pm+TVHbW5cbW+CjYIWk8MY?=
 =?us-ascii?Q?hxtPN5D3MBmmyr607c7mtq9c6swX9NoQTaS7Kc0fh5fEtPbce7MWpBFJ3DoQ?=
 =?us-ascii?Q?Mr8259YS7Wjo2J8Hr7Pv7v1d3cIjE5OKgEtsxD5QUZMj9Ye8mDxnEhqRu2s7?=
 =?us-ascii?Q?XmCeARe/Jb/7oxjkEsN+EcbLR+FSjU0gIYg62EqwBbTydhLgH1p9w8DR4vzB?=
 =?us-ascii?Q?btbfe7mTmCBaJKkQpC8IrCnfVT9SjdJoA6zWVPh0RVuhp4ZRaLTM/QrSbRQu?=
 =?us-ascii?Q?J8EM9C2TTYQjUdnbzmcfoZwxnZw0v94eLUqvGZ6RX5j5AIPfBUGNvs+5Q8OU?=
 =?us-ascii?Q?eFIIqJY/nTKihW4lYDZJ6IHsMgSgLzc6NXAxVoZWasrEvTnv+fu437YiJmT7?=
 =?us-ascii?Q?1UnZkFBXBMU8dLozikMB58g+LkS/sueJmOUXT9vzZL15oOP4k1idPgdilFON?=
 =?us-ascii?Q?C2OFvD3Qp2icbBJVH39+XmIvPTz7HbqAs5NgrWKil6vuBrdFLXfn1leEW6eJ?=
 =?us-ascii?Q?f57BvdnB2oEXWWQYZbalqb/dHMiXCT20l7KAVvoYG95LNmvSeWv2o9kYhy/v?=
 =?us-ascii?Q?s0QoEy0YebX2PJJMUrd7EX+q9+LqtR5HJL1FNiVfX6dSPBzAu53cS8ajnwh7?=
 =?us-ascii?Q?rj45XtcALEK6GTPYIrt66QaXyil066/DwyxpI245EkihFFSbU1y93J4E4WCv?=
 =?us-ascii?Q?O+b/3BwfIZwjOgwhg7Am+Lrs8GPG27WW/L1UjZIp/XOMlBfNKd53aqc+4E1O?=
 =?us-ascii?Q?oKfAXW4CAJEiJ3ZyZ/t5QK6D6n3xCAjQv+wM0EWDaf3ppf8gx3aBWjEJh0yX?=
 =?us-ascii?Q?dShG3hMny9/2iAD6tmra5E6rnwuZG4ahx0faAWs9cmjauPh8tH/lIJiuBTgQ?=
 =?us-ascii?Q?zjIZTWinI2FU6CF8RDzrfOi4KLvcsVir7/lFxmYY2PfuJh7Z6+wumTiOSfBU?=
 =?us-ascii?Q?N/7mJz947ycS6Ud/lYDhT3wlz5ucD0CcmAUdfKhuDp8Yu7Ut6r4a3VDnwuYP?=
 =?us-ascii?Q?4CP8u5loXJEQ5hBulg5XVxkok2r7fgv1Mc9qVkFu5i6jJ7DVUSz9B9Fy7Q90?=
 =?us-ascii?Q?SwGI5Xtj/uW7HBc73EksZzRabbUs/VOOWjm0QdJ7OHgYCZS7QEfI5zEUGpGo?=
 =?us-ascii?Q?0wkwFGtqXryOXWSU69QONoStM80DghLOHdX68U00qV//emxMxS1f5hcTNapq?=
 =?us-ascii?Q?bkucHxpLosvvVrhl03Uk7BClDBVufvUomM35oDKyVBKPgJCshr0+B2ki8gxU?=
 =?us-ascii?Q?mDNFNkBCvQbM68N2H2DoNCllEszJ+b+RkymPJt1W/RfSXjyBrJK7y7zIq+bG?=
 =?us-ascii?Q?g4mzEiI7tjYp1wFlhYcXRrBLp6o0A7d+wZ52i2BMGnILkLOVGQ6Kw2WMmx1u?=
 =?us-ascii?Q?voBpLLOCrlBsPB8eb2F20bV84Cm1jvbNidVKbfXAGGViX7dw7wSX9j6K9olr?=
 =?us-ascii?Q?K29SoqkTSN3Rt5SZ09VUo7F0S9hGZyDNVBRcjtaLRuzMavXjMSGZtWhv6/ug?=
X-MS-Exchange-AntiSpam-MessageData-1: mfSrReOdbJNUQvuo01dt8rPNo0P4iJ7trC0=
X-Exchange-RoutingPolicyChecked:
	Qdg7oEQJdHuoLyN2/epPnlp3ogtMbND3U07z4vfkq5eFVnbihxNLyVVoc5f7MtBFUBsIGBYP9nrDy3bIGKBAqqKzDe/r0nLt0f13j1jAo9jj80Hld6MZ0Q7nqvw2Z8mgzrp0BdzRcFKKn4uaDGemJsp9DlNkUVSaGj/+GZ0tCRMCQ2xurLqlql8UGR18pcU5X+LNThNiKNTjVD/KLAVUermvlfsfALq3Hs0aazzgPcQFyjXGhjTTPiBKpmVroZFLni1wc/bKWrkiOszkwGIrj91twsx9y2um0ujG5nVxQhyX7siHxVlRJDHxSZUgGv/2rr6okd9BUqMkENLXJLR4Sg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	F+mqTaaS4Uci4sIygkiFmLZTMSr843QDzoUf1baRgzlGW6wmTQ4I2D4YnUCIiq/mc9JWBDbEdET8MMjypdezWjC+PcM1bpRojJw8JwLy2u3G9tLpB5wHGcLVvndPM4O5idSW7vrSW/BpRm+DnRRVSTiIt4pXblTdavN45PzXwS/mGa3rs6qe+A9YZukOeZERQLcSVfIS4bZpIWWQNAf+iJSlvFczh3aBhK5Iqf6Cg/MA3ZXnSlK8QXBGJyvmWkgJUH2ItmLv2KTWT8zPOB1h13zRFOPfRnu81i7+7N+5OFvLyWD9tQTZBJOXqxOOx/GnauPl5pdbCVKQ6WCH5CL6FMNdGxZkk/sR5d18P6b0TuxIj5rcUAkdZ1HpP+KVTAZrRxAjHv7ZqsmE5JmTtExZGXXEnACuN4rTQ98ZhmpQS6iL3xKkHgXjhvM9B23Cd+U33G2X5QB8a0gCguPzI1CNAU4SyCD8qVFUvcuVy0rOocRRcpLuoGDdkGa8gwusVKZbVhyOX/Xl57ewBDJSq/2HcSbbEuBLevZpax8tVBHYMNKeGLLv2LQ2+N2kaKu45gsIgIatUQoYmBxfTjjkD2/azTxHjSvVO6+wlHR4/Go9z51SHaH2B1Jfn1+OmwoW7BuX
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71af0d40-caed-4e9d-7904-08df547aa781
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:56:28.3993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZPMLNu9kvEz7vE43m9RscO/N5ePQ9NWNZ1frhztepL+oHZTzeH/csWvjf64Ua6K8nwvTzO3Lk8YMQmpPqXXmYvFm0gU41A3pOEAnhGXlih8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH4PPF3F5F0128C

When cow_file_range() fails halfway through submitting a range,
extent_write_locked_range() already unlocked locked_folio for the
submitted part, so the caller must not unlock it again.

cow_file_range() recorded the error and cleaned up the rest of the
range, but left the blocks of locked_folio in it locked. End and unlock
the locked range.

Fixes: 898793d992c2 ("btrfs: zoned: write out partially allocated region")
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---

Changes to v1:
- Handle the case where locked_folio == NULL (can come from
  submit_uncompressed_range())
- Handle case where async compression already unlocked the folio

 fs/btrfs/inode.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index c857884b5155..0a9c5f429c3a 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1657,20 +1657,33 @@ static noinline int run_delalloc_cow(struct btrfs_inode *inode,
 				     struct folio *locked_folio, u64 start,
 				     u64 end, struct writeback_control *wbc)
 {
+	const u64 orig_start = start;
+	const u64 locked_end = locked_folio ? folio_next_pos(locked_folio) : 0;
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
+	if (start == orig_start || !locked_folio)
+		return ret;
+
+	unlock_end = min(end + 1, locked_end);
+	if (start < unlock_end)
+		btrfs_folio_end_lock(inode->root->fs_info, locked_folio, start,
+				     unlock_end - start);
+	return 1;
 }
 
 static int fallback_to_cow(struct btrfs_inode *inode,
-- 
2.56.1

