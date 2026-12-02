Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176245;
	b=fKsjW0Aq5RwqQ54Dkc23OJMuNoHuYwk/Spr63XSPxVTzphjp8ZMu4uTfK9KoigSJKWTr
	 N/Lz7GnbK25ivFcriQFaTMLRevMzT67w8u31pASWgAXb7TRFmmHZTQznK5mGE4i7WUDmL
	 0aCkAWUnmsUdO8zMglbleDF/ksXJWLXD9EUqeZvRGFuRQpzDP/akSVrLOFwkJ7j+PmxXn
	 7mDMwV87dz07NR7Gw7FF2Z5TB0PBF51fqOpM9mY+iO8Kz3Mz875m9SNa1g5qTlJnQPpvt
	 3aV9ab/HhzWj83M9+pxnNWRgUZDTqCdmGowF/Kj7GZ0NAApx7BR5ZH5HQOKbMCtbJwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176245;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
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
	bh=rnYDu6pw5qqz/n8lIQiPFOiyrrWJSkA8OEGbq/Ey/3E=;
	b=PnJ8XHZhLlep0GugHGg5x3OJNEaQHGm9SyaFQFse0hT/2+Bkr2p2mLCCgdByIPArfBMg
	 lOxpuZ2mCNbNM5jG1QSE67Rtd2ljh1kTN75yt6f6wQG4srC2VU9MUSkuW9ZKA5QnA4zSy
	 YxtBRLZ+8l5Vm0qlOrZ0lf4VnqKLP2iv9etbHY8qonoRG4MEfsGDcku04aSkmcumx1VvR
	 akqiu9W4UXH4ufzDW3KlIzIPAq+g2k8dF14HnxY5KLNNHDHIT48SZhsQTZCmL+PWAmLC6
	 y15/qXuBvaYDWFso/7LTkVwZ/nJcreIu3e8FPiwfb1SLzaCbsD+wGbhCPuBgZeeSRXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ew0Hv590;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=lTV1xw9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F9B606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F9B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ew0Hv590;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=lTV1xw9J
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796176253; x=1827712253;
  h=content-transfer-encoding:date:message-id:subject:cc:
   from:to:references:in-reply-to:mime-version;
  bh=rnYDu6pw5qqz/n8lIQiPFOiyrrWJSkA8OEGbq/Ey/3E=;
  b=ew0Hv590VNXvUNoO080iYTLHGEd6xxa/GhV+JKh0zmlOZYBmZXMcQwNB
   SMCwZ2jsQXQ8OKsgwXYlepWaQvY5k/PnlnBnRBeF9LPoXfwEip2nMiwgq
   8uGZLMCoOrmj+dA4equk+ul5U3pk3a0W5U4OofoxPKkLsRVDsuhu/kYN2
   cDVvm3Z2qWtqxg8/RZUyWAUwVUsYFoX4mPDQkiXL3oZJvKW6V+hoVelnc
   YWx+y2grEzlMTWFfYX6odOyp3+BeGZUvtkbfRrGMo0sYud/7K+m1E4s2i
   57fKifq3MkL6K86bn9mu9POgYcN+Ls6UxcQbmuZqAVtDH896bZxrlZaAO
   w==;
X-CSE-ConnectionGUID: 67MWe55+QGGbTkDQwcRqsg==
X-CSE-MsgGUID: RXQeWolGSnq+CAQOGi7wsw==
X-IronPort-AV: E=Sophos;i="6.27,245,1786982400"; 
   d="scan'208";a="163245368"
Received: from mail-eastusazon11011035.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.35])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 09:50:45 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yDaci+p//XJnz9e0s6PwULPAtXLEEvSuNHOzUXmI4bfcd7cjY3iiq1GLnjgjH5DIMG8g3vfhVKdoFSnLmZeUktOmc++axBMOBcgPPD7K84IHtPW3aKc4JBsjatMyLn+fOYnYKPACzpBjjbH/QtFQvmFCEF3h6k2BXeIiRjUNnOqTjxkOwJt4Q8d5YEkK7fPNQ2ti7FlhYCkxiD7pRlWzKGV5sRgozLnhTNsu5j+LN6B16vsa/CFLyJrQ0fLUsBTFvYbzh1jz/QxRRqtesh4brYjOy3l+rjj98tj9c3E5BMcnrt33A9sEZXFDm9OQ1FkOGMulhWPOU7T5gdNH05737w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rnYDu6pw5qqz/n8lIQiPFOiyrrWJSkA8OEGbq/Ey/3E=;
 b=LfA5/Oa7fUM7Q0Zxcw2s4scWu+tc3Fhj1Y6RhxzIyCzlwxwGAV+CMQmYh6xtqXCgP+EIBf1uhsn0cR2Ie6CjMjEVjCkb1Viwj5Sfbdi/QSKEI+oVaYvjqbFA9hWYJ8AYwQo8cPctqF+B6ETM2gJA780kzcJrpyfb6FKR8IRL3OJL6shfwkwCusGtwCZKlwFmoBYvEfOrBLMIe7/AU7yDD9rp445B8zwRyMGo2wbk78wfA1P/np8P14dqdc/Sj5TZY6TOw0B/rM1cAw9ufYcvY+OSlgzjWSYkBz77A1vH6k/7kD1kkEeSytiJfecKQwpzV8hzrSxyt9kipiX1UA2fRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rnYDu6pw5qqz/n8lIQiPFOiyrrWJSkA8OEGbq/Ey/3E=;
 b=lTV1xw9JhP3Zv14E7bVOgzew98DJlcAfBYB4rzSUf71ub8zVoyhJdPm7xbK3yhw1vBF9ILiC/5uXKjCpBkjRNc0y0m5J3BSzSs/JehL8fRw/d0CZ2//f4A0a49wBQimRi1zgCAXt/OEeIYLPTclgNIG59Z+EXJlG5uI7xv2XAlc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by SJ0PR04MB7296.namprd04.prod.outlook.com (2603:10b6:a03:295::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:50:33 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:50:32 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 10:50:27 +0900
Message-Id: <DN9VBZOZQI0P.2Q5NFN468CKAJ@wdc.com>
Subject: Re: [PATCH v8 01/27] btrfs: zoned: don't wait for a zone finish
 after a filesystem error
Cc: "Damien Le Moal" <dlemoal@kernel.org>, "Naohiro Aota"
 <naohiro.aota@wdc.com>, "Boris Burkov" <boris@bur.io>, "Filipe Manana"
 <fdmanana@suse.com>, "David Sterba" <dsterba@suse.com>, "Josef Bacik"
 <josef@toxicpanda.com>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>,
 <linux-btrfs@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261125102956.266389-1-johannes.thumshirn@wdc.com>
 <20261125102956.266389-2-johannes.thumshirn@wdc.com>
In-Reply-To: <20261125102956.266389-2-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TYCP301CA0032.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::15) To LV3PR04MB9258.namprd04.prod.outlook.com
 (2603:10b6:408:26a::17)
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
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|SJ0PR04MB7296:EE_
X-MS-Office365-Filtering-Correlation-Id: 7553268d-c43e-41a7-e8a4-08df5016a6ba
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|10070799003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|56012099006|261026140227099003|10067099003|261026121527099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	dRDDsNFuhTgznn1S7zlz4Fyn0tOduanJ/GgoYEzYoxTIQemuwELr2FAoJpMYUEG4zTTdxzctyRg8hODxznqZadAg7/WTAQqKPTkR8JjgUrggya/u9j7VL4sbMOg92MZtrcPBhhagXeGcLLAHac5edxgf2e2Ksu4Bm2gN9sOItYVX58MxQ37nfxzOAZrMJdpERC4EFA2apQD6rVQvpbY6qMef6x94rt4TV6NNZUjyU0tJ4oQvR2O03HhnRirROBn3KGnu8RnOq4GRi98c6ZhL0yBlN3FE79+9UCG7vfZFVWKB02h51ByPyF8l95XqcqwMfxGCmY8B50K/4vXhsHzPb4IKvMozogIjX4zwkIUEJg+GWRfNdNm0Fls97mViKK4EHanLajISHd7xc9fmpN32HF+TtnTVdzedTAqN96DKSJMK6BpAPNdYi3cslj9WAfLNe53HoOPC5DQ0v3u5LtJjL0cph0ajwy3Ly2rjFLAVQ5APlLicDYQZR9RD6qcoi4J5rBGuLVBpZcGy2MMNxRFAPYilE5Dsbqr+QdRlO+8g59Y27N3EMPsdMbcpnfpAy8aGh4zzU98TXo33JQrHfK0asGDX8MhM3qTr2sx5s/QdgJJltbQUBsOJ9yXkA72SZcI2XN1cm9fruqtae0A1W3oErSuNPFOHCtB+k4UoUGf69MA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(10070799003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(56012099006)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZmtkOWhKbXRpbGNhM2ZZVnlLMHNFSU5md1pWOTRSR1UrYk1XZVVXbWFlS1pq?=
 =?utf-8?B?RnZDQWxzYm1rZVcxU01tVmkrdzBKaWNOZFNSWFRCRDVQWEhMQnptbnZJMGln?=
 =?utf-8?B?bUxmNHB6UlNBdGpOZzRVN3ZaNUlJWFlweGxFeGwwMlZCcGxkcDhuZ2lKMGtH?=
 =?utf-8?B?UzIwclc1YlE4QXlVTWZwY3p4RGFZaGJubjczYkNlRTRodUlXL1VKdlVTZS85?=
 =?utf-8?B?TnB5aUJob25wcXlsSUFaMlJya2pmQ0JRVlZIS2swalhRMHV6UkZoY1JhNVV3?=
 =?utf-8?B?VDB2bGZJZkNrUkszeElHSHZYTWwxdnl0em01b0dSOFc4bHoxTmZKM1pLaFZF?=
 =?utf-8?B?cmF0eGVnTVpJK2hFaVBjSUxHRFQyYXIvQ1pId2lzd25OQXR3ZVhWMm1sN1Er?=
 =?utf-8?B?UWw5djZTY2h2S3FRZkxlZWROdDFEWXFJVUphQzVLSnFLQWRsSGprWHIxb3JF?=
 =?utf-8?B?OFVxa2VrTEJtUzNVdkVhc0t3cFl2R21USEZucnhsUUN5ejk0TUtGa1lPY3Jx?=
 =?utf-8?B?VFBEMlBHM0dTQTFHK1FWUFpTTTFFK0hrSXFrT2Z2blp4dTlweHJGYWxKeDMw?=
 =?utf-8?B?WmFTNjF2UjM0eG5YTUVoRDd4dzc5Mkd5VFNJUCsydStJaisxOU9hbmM1WmRl?=
 =?utf-8?B?alIrdTdjTXRaOVBxQUozZG85ZDlDYlUxR0srdGI5S25qSGwxanhQNDZJT29B?=
 =?utf-8?B?WkVsYTNKamM5ZjFOdDNyTkdkVEdKNlUxNWU4YVVGY2Q0cmgzdldPS29BM3Ew?=
 =?utf-8?B?M092dHhjR3Qza3A0UG5Sa0NjT0M2TU9aVE9BNTdOeEIyL250aTJrdkMvbFpL?=
 =?utf-8?B?bEtzeHVvb0h1UnZZRWZTbGRWRzA3NHZzUHJrYUJOMFM1M2tRN3IvTEtUSE9I?=
 =?utf-8?B?Y00xajJjWDVCb05INFlZdHRNWVc0aHErNUVpVS9PQXQ5MkpyUUJCdC80eVor?=
 =?utf-8?B?aDBSMCtmTkdMTXB1b1BycUxublhDV1VSb0VSajFkQVJKVmFiS2ptSnVNejd6?=
 =?utf-8?B?Y1B0MUtreUtKaVJGUWZRbTMyQ3VqOXMveUdzcFRiTmtaVVlvbHcvSWxYTUJm?=
 =?utf-8?B?N2p0TmRoZnM5dGxCL0t6RUh6SUdZbm9jOWJhOGhrTFBjeE9OT1IzN3dGL25M?=
 =?utf-8?B?bGxNbVlaSHdNOHUzcndGZ1J0dkJaaHYrZVhqd0svSUUrOFduYklHOXFrMmov?=
 =?utf-8?B?dG5hek91RTZJb3Q3dklEa2JFQlZIYkppcjFOZUxmQURwZS9FVjk0RWpvQW5q?=
 =?utf-8?B?Qy9QOUNCc3JkQkJRSFBkZmFTUWtmZTc5VmI1MjYyZUZDbjhWU3g1YTJoaXJG?=
 =?utf-8?B?aTU3clNHdDVuSUdnY1JnZTNJMmFXWTIvaFFGdFM5cEtjSTNxQ2ZNNzlpSkda?=
 =?utf-8?B?TTI3ak45dXR5TUZxZlhCMzBaQkdkNHVhc01ZLy85OU10UmtrUVhEWVM1SnM3?=
 =?utf-8?B?RVpFdmF2bnBzVjhYVkZnTTNBOWxBcjlWQjlYdnVkbGVNVnl2Q3RJZmwwYTRF?=
 =?utf-8?B?WjNBQ2NrYi9kY2dRZDNmVUpmUndZRW9nN0p5Vm51bUVMdU1mbGRCanJkR0VI?=
 =?utf-8?B?and6SktLeHcvSWxDTlNVWm9kckdHTDRGNkNjUkRCL2xZcDlSL0wrVDY1Rk1w?=
 =?utf-8?B?RWt0cGJXaWQ3MklQb1Nsank0MmtrYTFtTjR6b1A0VWhFRncvZms1b2dpSS9k?=
 =?utf-8?B?OFNKUDRrcWdNOU1SYmcwSVZCOFg5V1pNc0hkWlMrTlZwbHFZWUJ3RzhLSnJJ?=
 =?utf-8?B?SnNzNFFudmFDRUQ4MW55NGFsZmJVbDlldWZDNCs2M2dZemgvT1lRamJUOWg3?=
 =?utf-8?B?aHRUY3NTL1pRaDFhT3J2cmh6eHpmTTRGVjlTT0sxRXY5ejdsZHJLemhkamdj?=
 =?utf-8?B?MUZSUm9uQnozUUhqSnJxcnlhdnVoTkEraG9wUURrbXhxYlVwYzBSemUzcE1R?=
 =?utf-8?B?MHFiLzlJVXFXblRPeU9VQjNPR3ROWVRzVUE0N0VDZUdUdEtNUnI4Vml3NmR3?=
 =?utf-8?B?T284Y2RtRW5oRTFFWjRGSHo4Z0RRSEhOdHVXbkJ3NUFlemV1REZuKzBZQWZ5?=
 =?utf-8?B?MWU2bktCWENCWmVaSFNrMkRDQk5LSWtDT3U2WWxHb3FXVEw4ZHUvT3dzZE5Z?=
 =?utf-8?B?eFE3YlJXblJKZEhLMWRjWGRMOXJUT08xcldwVnJUM0xoWWVhNnFUNk4wb3hP?=
 =?utf-8?B?MWgrSU9zQTYwcTBvcStGeEpwbjhJc3BJc3JuVUtHdTY4ajBXcFFROW1QeUFK?=
 =?utf-8?B?T25WenQvbURnMVJLOTM3WXIrMWRFSWRkSStxQVUvYXBwQ0NlK09MaFBRaEJB?=
 =?utf-8?B?NGkveW41Yi9sTWRBTnBhTU5PSWNabDQwbFBoY01mekxtN0JLdlRSajg0T3Yx?=
 =?utf-8?Q?jWV0O7Pj9MlfJqH5nDK1zvg5mXVnwwaw5GcLMK8QdFmkJ?=
X-MS-Exchange-AntiSpam-MessageData-1: ypXGiIc4jkGi0A==
X-Exchange-RoutingPolicyChecked:
	O6sMm/jTZTjqmBzmxLPOsn39rjv9auZoC5XIa8DR2Yd6E8HKYmnEeoI8bVHnlX5nsNq/1bKGkmkxgg+4xgeNUWQIYUUdM9KUO9T2gGh0KoCOgIjz03BzLhiLj0D2OMHx/K4QDCukq5KrcAC38hRVyMxguUl7+tfU2NgHVeEbNIf+a7ka21XHzECty5rwQAIce6j/xYlwOFYLoMiiPsZ89HLRh8EIBCpxL86VwSln1oIENJHOsqsKs2PuzqUr4zO7/OWQRAp4A1v6Yn3PPYjZT04dT/dCH0G/G1x4JHqMPa6VNYKj66yeV0uv21nqqSpb7D2hoTA4BeYpDWNXKe+nVQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZtNQb1G7+lVPBBVweqqbLwtvR9noh7ydgleFjC55vOUEqIgEt49GPwOadA3EslSG9VOBP5q6LLmVak0szwzVWwzdZ7bMBUAG7CcviIQcbxdQWXoyJ3FHTPfIeYOYgXk4CMohWBggL9SRTe6Crrpqu/Sw6d35gcKW2RkkUc6TLKuY2EuQyUz1Ix2qTTBWoyvZQhoZKmvlvxWvdUoGP+jb/mX6ebz6LvN3ZV1/V8cx9FKaWwb8Sz15Od3HfPBiCeXrYAF7AvIbbOsyvDC8EVgPAiGrA9vyCcLaUl193vA2rTSQpCqyUnJV23LKxbDc2b0eWIRzGAbkG7Vxe+CanCiNDrQHRKIV3UFvMEwHTuIalIPj79MvXsZvUhFHSILgYOr6pcijrgN7sTVqrx4Ts48/JBo2s/TQmHrYo6jCi13Z7m3GLU/Bg1o5W7DM/0ZNkIrt9PK4iQ9WTxFAQzWSc9OqSouom+puZ+2K4IMylCM6DMpST06vjUvdzoIF1++zV0AsadUI8p5t7b30EK/LUTmzLM/4YrxlG3kmAnhX4g1px+XuDDUFMYT6RjTBGqB/JpHW9dg9FkkfWL7ma28q1IxibzxzBaLvyJbywFV0sCG9g3VDk7ugkXwAzLue9PcBYZYb
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7553268d-c43e-41a7-e8a4-08df5016a6ba
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:50:32.8743
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zrTT9TumKMKO0a9FJWZmG8RtGf0BywhSLjMz2FmnZ727ymbcSGeS/dIKd7RCBGYxVZcv9aWizjYVXwi4NckkkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB7296

On Wed Nov 25, 2026 at 7:29 PM JST, Johannes Thumshirn wrote:
> When no zone can be activated, buffered writeback in cow_file_range() and
> direct IO in btrfs_new_extent_direct() wait uninterruptibly for
> BTRFS_FS_NEED_ZONE_FINISH to be cleared, which only happens once a zone
> is finished.
>
> After a transaction abort or an emergency shutdown no zone gets finished
> anymore, so the waiters sleep forever. With writeback holding locked
> folios, btrfs_cleanup_transaction() then blocks in
> invalidate_inode_pages2_range() as well. generic/388 hangs this way.
>
> Clear the bit and wake the waiters when the filesystem error is set,
> clear it again if it gets set after an error was recorded, and let the
> waiters bail out with the filesystem error.
>
> Fixes: 2ce543f47843 ("btrfs: zoned: wait until zone is finished when allo=
cation didn't progress")
> Fixes: 776a838f1fa9 ("btrfs: zoned: wait for data BG to be finished on di=
rect IO allocation")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Looks good and necessary.

Reviewed-by: Naohiro Aota <naohiro.aota@wdc.com>
