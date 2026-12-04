Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395200;
	b=2bC/QCDZFRXToT6i1bqaJo/XXdDNGtcnSSSnTaUgm8uGmmtzCxIeFCcivI91BTqVsttg
	 3ggfGYfUVOd00n2pGuG/75obn/vteeL+Cs0v6m6E5NiLeCc5Sap6DdVJUc41alGlbg162
	 OJQ0WctEw5SM5qvCA0iszTL3OSY9uZ2mmBSmg6E8CdGdh0QZ+WpN2pIbKZahZfeH49Imt
	 TIzJQeUETFGf1wGE4lBxfozR1OSLf5bOjrHhNtNLSixrFv8OFRgEh58qGrtesEbEHVHX/
	 xhKKszB4yU/Ui0IEVy5yEwzdCCderN9zv0RdudtTgWLQ2oLm4dqG3kAKddma2ZCTTaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395200;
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
	bh=XXED7arw3JlN+6gIRmCo0KqIFLPOa8V2UVBZ+6VAi0A=;
	b=VKYDbRKDtuWKHpseEf8dkUrn5marGY4sIqha9Ffif1p69sw2czZpyS4brPcZPiN5Wrg/
	 VzohXyy72dsGGjYX1Hg6mFlhMt3YHsnW2wi0HDMB/+ODSyXGXTzQitbjrDMnm1rf5KMgh
	 1q/hakM++6T9hY/eY5iyvzNmG4QeWwCfpuPspE73wJpUbDLL5gdvqXKRy2sRRTlws8gHv
	 P1OZc/quYbzjxkR1psVauTgie+DAQH6zR4YGdwmRHenV4GIIULYQKkkUeepFk7N9kVvHB
	 QpecS/i6AQPUAyUpzsLpKEIarNu15LdNU6VslSO5bHYJLDAVnRdhq0UV1sMV92bVvgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=IVabCKCH;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=F3JrR689;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA5F606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 14:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=IVabCKCH;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=F3JrR689
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796395200; x=1827931200;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=kQN0DgnvOnAosJYOfgULfXkSMxsfzKt5pRbGseO+VQk=;
  b=IVabCKCH/M01yew/fAFEu13/3kePygX7/TjlM/MOL0zvDYWBChczGD5m
   Yzjc2whezFUrWo9KDhp3sKaujCKHaQYhResY5k1XTgLbjLJLrAYPCl5jI
   fMNx+opng7kL+8XU9ul9EWTgT/DGoUa6vsTN9awPTOWDTEZTI1e4rpglu
   vdr0P+v+HfNgN6Vp8mLnl8dmonet31WW51vCM1KaXe0Y0nW7trqIHCb2b
   YAc4eHcDH+GLjGEX4PTrQ79AF2H9Blrw6WQgttamHGc8tdNIAiVBN0SC6
   X3q0+cAkBhJcjwA8roS6nMUNqlFLLJ51pBXAs6e7OnlcHEBaF1tCZHJ9s
   g==;
X-CSE-ConnectionGUID: 0exb6ewYTZaNVYfUYZmkpw==
X-CSE-MsgGUID: oAnaznuTQ4uFnRye12U1mw==
X-IronPort-AV: E=Sophos;i="6.29,78,1794844800"; 
   d="scan'208";a="160870910"
Received: from mail-northcentralusazon11013031.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.31])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 22:39:58 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dWTz4nDWShSLroVO6YOyGNJr32hgM/gQz0hi210thz5gpyxKeYyx1uRngmPl1uJKL4pX+pr+aKJFL33CK8KLYWjaNW+8e50Z1z9Ft2op/551m0jzxw6nTdt9bc9zRSRP77UhDDFI21mwxjPXc9xYcar9aTFZRpvRNBm7mmEJ0h1zXmXq4AkF/10kBwSLFT4MddLNy7ZJKf5jgUmCayfvnUq9cczNQyyQJreiYByL3h4X4dOZaLf3lFOjV/YIbi7evN/9SUpvkEO1DuKkMd+Qw4ZCRFHBrDWiMK5CyXrWRxyo/fFFUv1HWFxWrg8G8OK1BKxIs+JF/+Nfz+3f5bkMng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XXED7arw3JlN+6gIRmCo0KqIFLPOa8V2UVBZ+6VAi0A=;
 b=Gnm35acnElkVdItqbb03Y3iMYEdBgar5c2oJ3NyTb6d1/tb8fCotcN9Pr+7CEpyUdSHGllXBXpsJl3f/UHw97IbDDj7uziM4oqP0vAVBcU0jkaKbaa8BuVVThWp4rCTbqvpnqBMyaCjD+U1NcfZ/sj/45Vniq9hry9PHz2kCRqO+7KCRse4KqWTzBu755H5DEYJTH2lppqtjzCbjlvDpJ9nR5XmxWTAkSbC8Sm8/IT6Cvp6mCspwgbrAKNBAAFMG81jE+MMFS1c6sRSx+PEkm9/URkjKVMZIvclPqmN7ZgnFB8OtbPE7LztAhI6f38177h6LQj/CRFwPjHEWmV4H1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XXED7arw3JlN+6gIRmCo0KqIFLPOa8V2UVBZ+6VAi0A=;
 b=F3JrR689xK5icV0Z7pikWSemYBPSxWEjpyFSRUJ/yOSwAe7a+Uw7bkZlxUcGyd811Bvm880la3jHG4+pW4zJEIL1VFQnHAIcqd6VxdY2zwYDHe+EO+H11GZrmNuOhVpDK2C8rEcR609ZA7/Qj1dgsAIPDr0FbVAjfFQxLkFScrM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ0PR04MB7711.namprd04.prod.outlook.com (2603:10b6:a03:321::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:39:56 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 14:39:56 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH 0/2] btrfs: zoned: small fixups for zoned data placement series
Date: Fri,  4 Dec 2026 15:39:37 +0100
Message-ID: <20261204143939.2275221-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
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
X-MS-Office365-Filtering-Correlation-Id: 59bbebed-3ca1-4385-7d11-08df52147734
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|19092799006|10070799003|366016|1800799024|376014|11063799006|18002099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 IJ0k425LOq2mUg670gP8dcBhgKI4POyY9eMdJdxNLcQRVrT39cYlidpyyA0/v0ZvPx/aBIFySNN0Bwa5tJbhDwQkWJCmMfRWiWOsLo2SRmypfY6oP9MkCGPNF6ka5HRy046SGb1eoA32uQE+I0sBI8ZjKdL2lWlwmcXQ+u4DKHaJeEjUqcG7BbBZQrfXGYluVmggF2bS6qurNA9SmrVeprNAZ6JfppmOX0bQmRM1ZczwZSgXBoXUOR8Cy5WI8adtmaxV3mZpz67pPWNpRjo8M3L4x7Rqryso2zw+QuNcMY9D28Qlbr6pI52HQ2XwoIfelM4OWq+p7vTST33YzfcC8kvRon1xDKc1N+RLhfmgLpknVUpCwab4qp4k3Yi96G94Y8PmBWni1awrFcHwaHa1OB0d8IpCLNdZV3DKNT5sxb0ilwqI23a2RsJL/l3ElnUSQOXElTIroiyAWSykIwkV44363zPC9RjCLz0xbKCowYjJzjstFhyo1dCM2V6LH5OTFpH5vM5DKkkkS6ojuSKhSIImCoSrSXdeGMfq+o3OSqXe5RGvIMCLqQeAqVX+jctGBcyEixVRO1MD7TYEhRP3ZmZqvDB6/sbW5BqpCwdp+Y4t68JOQ9/TbfhzV1Vr7ukgfK7AuKmfbmscr/tvAE3gi+WQ9NSFjMibK3NJCdoVRJg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(10070799003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?4/gXg4QKpAsXeRtL6E0IYRqbxRWcgROK65R41nPP6UDZwFYq9ne5CbkNrUOn?=
 =?us-ascii?Q?e7YN3MmMdv+GgLjxe30DkMpx3Vk0AXIAChjer8yCnqhfPYcOOoqVJZQi2LGI?=
 =?us-ascii?Q?ajn/hDoFuJlLh29WtgeixTXgw3kOvI6uYpuWUOeYaLltpaevdkFx2tIIWgzQ?=
 =?us-ascii?Q?6coh4ipAZOSwLNmVKBBchrMYucFVbzjoQAJV8o1Rxw/ugGk71v5Cgf6T836m?=
 =?us-ascii?Q?e0wfvkvRNhYD/ajv5Jes/jnswZRj8la4J73GXC1cc1GgCUVjOyOhhQcPEevz?=
 =?us-ascii?Q?SswKPyvi7svLLhWhHYhLYyBRxIJ08/o9BlUzfLbEXNRx9XLNo/l2pdz1Vm8h?=
 =?us-ascii?Q?Edj8k3Mr8Ms4P/VInumUJFHILiVWolaPXSSX5WnQJwzcIqagSJ0vpaU4YZJf?=
 =?us-ascii?Q?PoUY/evIGX9+32g3HxA82ffwvaVlTLTbPOHTONnxACqAWReZ5fURhTpJo1rT?=
 =?us-ascii?Q?MPBVZ5/JOaqhkL0NRDB9X5Thzgsfojxk3PG64Y/SHRC9ccCyY0ZnB7AZ3VWQ?=
 =?us-ascii?Q?fnnYKLhcbBf7Y4a894rqc8KzY3s7rTscfh4G+ktppnA2CDZ5ITkVMZElejq2?=
 =?us-ascii?Q?T/J/VZsDzoVEu7sSU1uJvjzcWV6EAUzBv3Ph0WcZxwhdgoicxyIE9lfyncCp?=
 =?us-ascii?Q?pCGKiiGII3KOUurwyl7Y6lJknlhQQ4e3X1fJj29kv3WO+OsDquEh5K459zQP?=
 =?us-ascii?Q?T2+NRqQ5PU54jKvPi6B/IZcf5lpNDrTnDKhJDpE5SYrEiJJ+EKZE3+KqGcj0?=
 =?us-ascii?Q?ptLBM+2xqyVYqMdCE/Gx+RFTzGVsoI5C+xHmCtQV9u3xCf/ObizFOBe0eTSd?=
 =?us-ascii?Q?ciXW5GbrYv2eKiBNGG+Qw269wCLZrkCjwa5Q0gbZIpGw01PZSB3lAHUfW4vv?=
 =?us-ascii?Q?QxglyCV525yfYTkd3asBR/vGpmWjnRKSXYB7coZRTtCqHOXBslz977y7xq0H?=
 =?us-ascii?Q?mtwgmIvUD6yPicaTb2DpkAPPZowXV1BAfhEFdZ7fWmzJlaKEmlMm0s07PNmS?=
 =?us-ascii?Q?CkI3ON2uVficktTOtvUp1xgbtxdmConEIXQ7Y0msiAaf2hrKZNI3IyToKLdh?=
 =?us-ascii?Q?CQiz9Y201tpZf+i8vyNC+0QBNZR5ifspI9NmVmYPVhTRT6MMqaSrgMMFJ51A?=
 =?us-ascii?Q?0Ml7vU1QY8wcHmaEl+T+ef2EbqJ2qsumdD0835T/hoMT2ouTSj+i9e6zjNDI?=
 =?us-ascii?Q?WlkPMSzo+KF11cMwKkE/FoKfO3hrp1W8yI2pxfibHyHUK1rFU+CdwHlpdoEU?=
 =?us-ascii?Q?y/MpVByPJUZKUQWZc1n6VzGBMXY2rDnNdWlpD+AmhjxBAaTg1T+U8fUf8+2i?=
 =?us-ascii?Q?sNU9EHbo9OtxDPFHYTIU4ZikvKYarh57w6LUgC7qGEpfPWNYNw8DN80IuKia?=
 =?us-ascii?Q?nN8cwMpOI1vc5sRFZe7o/xMvHXomrrS2aj00i//9XnmiNthptzXqXRf1n0sk?=
 =?us-ascii?Q?Zdz0cTK1zEXI+PLKv729+WZMz0MYkQ1KUbIquSj4NRmHw+ZaKbLI8AFNfVv0?=
 =?us-ascii?Q?+pHAUEB0qGG5wkgMmBPO/xN/8WXVXcHeKBAbmzsa89Rv/VUDHL1Mk3eozldI?=
 =?us-ascii?Q?kGP42rDfg/o9/IRijcmd7agimBw0yLmuPjEHbfUN3XlzlproYrRPxdKMSuDz?=
 =?us-ascii?Q?1zX0xALk58V6ABr2caEVkR67E98Soja87PV4LqqPGHJqEuJ23Sigk8ipTfkK?=
 =?us-ascii?Q?La+adl8wzFBL4Ru0ty2fShg/oi9vgiECbOtTWHnbEcLks/46fk5EUunzkZ/P?=
 =?us-ascii?Q?cuR5kBGKW8I+fVuOdUABclaD+GeeBU+YdfgWn6rUvvXDMYcB/TkQLQMg+2vh?=
X-MS-Exchange-AntiSpam-MessageData-1: 5lFby2sBV8i3P1mFkWqnF8IeU2A2TpDBXv4=
X-Exchange-RoutingPolicyChecked:
	DTck+KycVQo8r5NxlzBytnMoSLGIzPUK+2cKHHOigjCEtRkFgJ0ikv27tL6wmorru6wK2l9fGPbS1potgmvIUkP+QcK6ICNAKyOGUWQ0doL8GZN9JvNMLacAu2ocb0ZjqwqKdcaNzOhbcCe9+nnNk1d4E96O8/xGOeO+sLC7j/ceEJCS64GLJbqo4b1VA4uQwYrgbRyF6QsNSgUgbXBzN5DlbkX48tgsN3ORdsjntN18uhz07OiEy9zpOlJn/pS53A7EZBUo4O4BZpHE8mpvoe+Fxz+ma5CHW3AjAIxngIMAsIKTaP4CMF0z9aJdv2mpl0xuxTM4GDXTRjcqiySIOA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/8EkJlXec2VoT2r4c8AGSvNQ8BbVIiDU/t/xM1E7C1Euhwd3ZddaL9v4vL+v+l3Yur9REIiarZb/yf/IeaKGr/yymu+yKljALbRClzmRA4yVNF/Ba2Wzd8WFtL61JADB7YpCmyuFERlV9/aGKxmSzzBu0b6w+oW8lMUBA4eL9/m6UYB8QdGy3fhyjHPH776tls/V8djnJ/p265dIbEpfgArG1j4YTHX3k9ONLceS5Jj0amviOSpJBsXyTyLCIM3TmLGCa9eaakzgs+fcnlIRvbK5f4NDaZs0r9vM1K8LzbS01Q1Udc2fIPyAxGfRU6/Xzd/KDWRNMFEj1O/HLGBV6se9c+PUWK2vbzjuvOC1dAmd8NTYYIlnACoJgmoQJe+Yqme4WcT15oMnmhO0BwWRnQWhxjgTQ2wbFd9RMYa0Zpxmx+AxbgzSxDcVjiLZy79PoQBMI2oaZ5uJplqmD83ouTWK8rvXfrVKP9R50Rp0UvOZoHKFHZgTcmcsMlUO5C39s6YtSjMHkqXa7aSpUSfUzEavprmnIhKC6uteNZBpXvT5wrwmprtUakvgWNazVRR3SoFP3ewH42FiWbwoO5qo8+sXS4REzMXq530R5SF6SqnMrAtjjvq1ZYXxFR7tJyJv
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59bbebed-3ca1-4385-7d11-08df52147734
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:39:56.5238
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qrLa7xMA7nmQgSKCkA2O8uyORrTDlZljbmt9W8eoUDuOPsIXUoLClyZ9WM7+89WujGsS7NliV6FZMJcQ1G25V8g+yXfhJ2DJ/EHD65cdAcg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB7711

Here are two small fixups for the zoned data placement series:
1. keeps at least one active meta zone so we don't run out of space for
metadata.

2. moves 'last_alloc' inside btrfs_inode per David's request.

Johannes Thumshirn (2):
  btrfs: zoned: keep active zones for a metadata block-group switch
  btrfs: zoned: move last_alloc in btrfs_inode

 fs/btrfs/btrfs_inode.h  |  4 ++--
 fs/btrfs/ordered-data.c |  6 ++++--
 fs/btrfs/zoned.c        | 14 ++++++++++++--
 3 files changed, 18 insertions(+), 6 deletions(-)

-- 
2.56.1

