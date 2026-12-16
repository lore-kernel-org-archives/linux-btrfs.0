Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451408;
	b=ehqh0BvcnFM/Dl6eheleaCErbTcwW6e3Mb3fayR5hBpmwcT/Wtp/nOU5WQbpHgseQS+n
	 5jMc+fiImUPN1uzwEfItboLdGvXiJD1G/1UlFpq8YXltpf0invGr43dmrGveiqur5S7sh
	 36wqnBfX1dwm5m48KDQTAXS8yZshr48z/pJw7xCWxEkTg8fYXttVe2rZQ/ckXhdg98drX
	 xcJXFNT1FDNtBEnf8FlPfYLtARwfDx1hEtmWgxrTDjONLbzAmAb7uE0g18WRlD91w7V+2
	 n6/gjM994exKL0VZovTs9fMeTHERnSjbe8s/dBYGhciDa8GyWpXKiWoFNa4jXFzv1Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/guRu9+Yt8CHKxa3oPiJIwvLE6IiyiYUSFInG3sXwmc=;
	b=NjFd2OK6Xf+m6icwQwyHS8N9+D02xTGlUA8NEI5HpMuZZ24vEnGrEzH+LH0AFB/40+Eu
	 hMVxgXvTSOOjf8Y97QlGH+PQTxW0BuRMsoVM6Frgt19v7qjTxslJngpJlPeldVe6zShDS
	 4RXmWEtuwNcQqN3KUeJL/xadZTo9Q3XTIeKKeZ9V+AebQq4ifXBq4MdhpZ6FKXBkAy2zX
	 6/6E+A1il9RjU/bhoeFlZ2pxeNNKyUwd1vW9kxTmT4l3++5jU7hTcUqUGWsfmFay0CMhT
	 5QdgYW/oxbk5mO7z987Yik966fZpV0YFiW2JanAbbFUIDmuE9f/rKDsG+crNp4ZzP8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iMdgTZsI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4581606A321;
	Wed, 16 Dec 2026 20:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4581606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iMdgTZsI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UXB3zNwbq0oCZ31mXYO0S70oR3GpKmjtaA1kqA9bUIxsw0wpBx0lUddcYRgwkrbRhhXjwBFmPAbVcuS/0FQSXXtvSLZU03KlRU5qp7ozMigr3MKiRPEWPaQrPhyIPk0BAWlLZbDTL66uY/8qFbSxqIqplNwh6ihj44ghay0fdgBvQ475ZAqOgfyopTcN0FKap37pVuyqK7CAZ9DadpDSsCx12rt0VWTn+UsKbYLfh6ZVOPkkD5J+G0b5+32TFqqZszu2otSSihYCNo24w+4DPfTKYblxDC7WFJdNSPzARiCaJEyAEOaa91786r06XF3i8MET+FjjB9yPutPtz3BRAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/guRu9+Yt8CHKxa3oPiJIwvLE6IiyiYUSFInG3sXwmc=;
 b=gFwyzEdtl39dEDSqmZX+yGVA1bZZeUDizPR58cW9TEuOsd+wiffa7wGIKTRsH3sZunH5Ol+BDVZadBB0RLT/exAu3853lX4ywG05WneLqGy8OrSZgxeFtreXFnjp5G/phoOE449bkvj1Wb/GsFjmRw4EZlTyi9U3SlplQ/HHGWuFscCcHb5G5wQC5u/MhepdLeZDGzPl6x6yRBObxXvczm9sYsvOp26G8yKd+eg1vVmHx/A4iE3t28lZdHXeMlvq07hdj3Jl1JZkY3RbcZfvUihlz4UMKjCD/SN8MHnxobg3pzSNoa5NJkD8ftJ1mFXqRe3K/oW/98J+jtznMkOUQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/guRu9+Yt8CHKxa3oPiJIwvLE6IiyiYUSFInG3sXwmc=;
 b=iMdgTZsIv9YKq61AILsZXWZkIgl++tOJzkK/IfVQjQUb35yFdBofL9iq/ayc2xrqi+UYOrpKVY1E/dScquuRPNd2mwduWkUmWpBSMte0QB3eeZ7XFVC5REZHyo48MNxz1z2rXKPnmPjFP62XqA0bGmk24LDMs46MULrE7iyBzt+NNvwifgdyg0iTky0W4eiGGCHbKByiwA7lV2l4bI7cb94lqKZU+s4pd7F0iVxZPSvlgygRpn6rRS4rt/kooqY2pcasFLdO9wNepjUpkoQXbrhW9AYDGmjh5kPAnh0FlVZg07IfcPJ1imVFjQ+8xpp/YoCFxIqqPR5EInHKJI52pA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:05 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:04 +0000
From: Zi Yan <ziy@nvidia.com>
Subject: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Date: Wed, 16 Dec 2026 15:02:51 -0500
Message-Id: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NUQ6CMBBEr9LstzXdRorhKoYQpFtcQyhuwZgQ7
 m4RPyfz5s0KiYQpQaVWEHpz4jjmgCcF3aMde9LscwZrrEODqFvvm6lvQhw4als4T+FqLqVByJN
 JKPDnp7tBiKLKs4P6KNJyf1I377I/KvRa8uF88PW2fQGRr1gijgAAAA==
X-Change-ID: 20261011-add_pg_folio-256def804701
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Phillip Lougher <phillip@squashfs.org.uk>, 
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0080.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::20) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b338def-fb7c-48bb-4c80-08df5baf9846
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|261026140227099003|261022075727099003|261028144727099003|261022115727099003|261022113327099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	0l1SopjJOg2J0ZjetoQ1Yd3wkdZ4uRK90Ok6sKnVlocgF378CjHn6k/VphfxcxIU2mvwa56D41X3QV724PTQEmFoAY7TPv272/WBWqMpQ9za2a6tiC1XWDMduHe7ik5j+eROehdGPle9E6uLH0xZhCyZpTTbzSye5sqMzaCD7tSKN/QxNyN7dNr+sO91dJSoz0/cXu3OC4BAbr/EhmFeBnQWGYsRone5enIOzvfj/BldQPVXQVBXBr7A8ad8CQ0iiCCoUk3+ElNI/YqOXsRO3oEjzKvidNEy9ffw4jFtMQnG83f/S5yc4wZPhR5sBvRccOfZwMK0nGe279833L4NYCLo8StcuujktIfgdvUrLhxnDFaoiX1TakhHA/CdSIbA/wKRZQbofqNHVGJoJUHTgAJes1NX1mNy/z2zCtKYHxbAD9Nw0ykN+TqMM725JgSZAze5Wg3P96QFdKpNrInL2MOrjeS5dRk80uKYvJvtke9VDuy+cBxEJcp6k+sGqCdnUwKPx863pCp0Bv1fyqWyGIuYb6vgQbxKnKBkxItW4xhvrkbl24RjwD7TQ9cLptFLQizkGbi8VDJMedYD+6T3l+Pm7n2pGm/Zxr5s9gUzrvIAxMvEWAcB3tp40Yiw3WZV+q0V+dHkqXAGYeXwfs/31rEtqHnwcL1w73ufJ285vBM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022115727099003)(261022113327099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2c0YmpwVmVqencxK2kwQ09mUDRkMEkwUWJuQmZteS9JUHBBUW0vbFVIcm5U?=
 =?utf-8?B?cng4eXM2ZnZyYnNSclBidjI5cVNmcFVqTnJpMWxmM1N6N1pjRHpUREJNWTRZ?=
 =?utf-8?B?WDJXTlNaRFJKNE5pSDFCS0VhQWk5WVVKZEkvZUZzZ0dZa3dCL1hkMUNYMmY2?=
 =?utf-8?B?aWE1eGRFNDFndlZBOWtHNFRhMi8wdjNQNnNRSjRHMzZWL3FZTlc5aWJrRTlE?=
 =?utf-8?B?bXF0c2tPOXVlbGJpZWdzN0M1WDdpb203QlRUVGZLdXRpbGtSZGlOdmx1VzJO?=
 =?utf-8?B?M1BqYUdWazArYy9JWUZIS2I2cW5WaWNkVlBmK2oySEhOYnNESFZEZzl0cnV5?=
 =?utf-8?B?akV6NjkyaVN3OUVYWG14cjNBb1JjMXpuT3FVVm9udDVJSm50SnBHTnlveW9J?=
 =?utf-8?B?UzVmcEdLOU1KT2NhS2liakd5ZXlMOEF4VDBsTzNqeWVReEo0cjRnbTVlODhK?=
 =?utf-8?B?dG90SXFCMEZJTGljc2h0bWRtd0dzTHNOUXpidEdKaU9DOEVIb2pqSWNGZk95?=
 =?utf-8?B?RnJIWk00R0VnRkdzRnE2WGlTYWVCckVsZEVqSnJZSWlUQUhwTnk0Sk1HcHhI?=
 =?utf-8?B?bUxpM2tYYjZSNmFkRCt3R09HbDBZbXphcmtEd2V1NWtubktkZDJhdnFOeDN4?=
 =?utf-8?B?YitCQWJnMzJ6YmhxS0RKeU9YcnBMeEM0UW5Lb1dsYThMRTdGN3VXNjg4aTNt?=
 =?utf-8?B?dXlBaGpoWUd6MkwvUEdERm5NRDFVM3ZjVE1vVFNVRUZKdnNlU1I5R3BVZWdT?=
 =?utf-8?B?REZESWJYV1QxV1RON0ZzcThJUmMxdGFLYTdURFZGZjVzTzlPc2F1RmJZWUw2?=
 =?utf-8?B?TUl5TnRNNWpLdmxtbmNIZnovTUNsYjJ2MURJY3FMeVR0Vm1BSjBmL1BTa214?=
 =?utf-8?B?TGszVlJydGJzY0F3NDM5QzAxa0h0VXVBQWY2ZHhERUhOYWh4RG5pcFRaNjBV?=
 =?utf-8?B?bnBNK2E2U3FISVpVNjZjdHRUSzlBa3VtQkxSVnNITmM2WERCa0VoelVIdkwr?=
 =?utf-8?B?YlVBeE5GVWpvbzVPNGpraEMvWW4yQ1luV0cvSFZpTTNKSnpzNVUwTmNLSkY4?=
 =?utf-8?B?dFFpN3BvbzFlRXE2TXRaUDNINllXVDFQZ3F3Zjlwb3Mwb0RUd3UwN2pyVVQr?=
 =?utf-8?B?ZjZtOTM5VzdoSEtVVHQ3cjQ1WkY3eE9ZWDNFOUtxWitJYXZRQTNibzR5ei9w?=
 =?utf-8?B?YWFTYWRhL0dhUzdLZzhkNlJtN1FLRXhyVTJ6OXJ2cVpKamJ6MmlwbzVQYjI4?=
 =?utf-8?B?SWprVUpteC8xdzB0WnMwYnVEeWZTQzJoTW9QSklkOUVUOEcxN1l3U1J3dFBn?=
 =?utf-8?B?bmVIUmkyV2lmOU5vdUVZN2dZNEpqRmp2TCtmTWk0VzZLYTY4dWo5TnV5MC9C?=
 =?utf-8?B?dGNtT0hCaEdkMm5lQ3UzNzQwNklRTCtIRDdKZS9DR3FqMEQwU0MrNjZjM0oy?=
 =?utf-8?B?clZyTmZ5ZEVyYUhqUngwbllGMTA5VVVhV2NuZUgzZEZ2TjAvcURYYit4dHBM?=
 =?utf-8?B?ZXM2d3NOYWk2Wm9QWE1SZUlGUkVDTkp2MVBiamFDS2dxR1I4SC9veUlYZVJ4?=
 =?utf-8?B?bjRRSUpWakMwWXNOeTczSUp3V1MvS1Joa3NzVG5JUi9OZ1BCOWsvU1UrZmlk?=
 =?utf-8?B?SHNZVUxYWlppMlRBejVpRDhhUlNpSndBNGxyMGsrN08rRmhLZGt6bmtCL1d6?=
 =?utf-8?B?M2dVRDhJRTdTNGI0RzV3dXE4azNTSi9rUzF4c0U1K3ZGMFN1MW1aZlFBemF4?=
 =?utf-8?B?SUlGTlp5bzVic0dEZllWQjNZZFMvWGl5UXJ3VmZTczBxMlVkREx4VDY1dUxi?=
 =?utf-8?B?OFFnTXNpT2Y1S2V3REV6Vkt2V0c3eVhlNUY1UjF6eE9HV05Tc1F0R3ZCeDdO?=
 =?utf-8?B?c0pHQnFjWXZMNGtxRmhRVXZZeGFhT3FneVRjRmRhYmxWUm5tL2hQL1lUcklB?=
 =?utf-8?B?QStPWW1kVmdKcWtIYXZaQmh0dmZNdHJob2ZxSUNDOUp0Qm5hQVJPaFBMejM0?=
 =?utf-8?B?RldQRE00enh5WnVvQ0ZEZlJ6NnhvQ0pTa0dyMVljTEFKNG4zcmViU1Q2WGk5?=
 =?utf-8?B?YWtBUHJ2c0E4NXp2MEZYVFhOT2JEblJnNm1JZmdhRG1WSTJRYTN1U1JyN1pm?=
 =?utf-8?B?TEJzU1hDS3lYRTlLK3d2YnI0MW0zdGg5T1lZelJXeVlYcllaMnV2VGhkME9k?=
 =?utf-8?B?eHFPcTRBVnFxNTJwV3pxVFRBOUxLMk9JVFI2SjZBbGROYTJXMHlCcC9IY3JS?=
 =?utf-8?B?VFZ1QldrZ21RTFNMTER3VW1DNFRzNzJHRFhwQzZBYzZYM21ldWhqR0lXNThn?=
 =?utf-8?Q?wLqBGqpCh/FcrSqY+q?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b338def-fb7c-48bb-4c80-08df5baf9846
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:04.6814
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0SgfKfKRLQWdsEMAl9gjAp+SCpRQTH9inBCto9BJeQTRevkCr1fVpxdRJOOtJ78B
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
"mm/page-flags: remove PG_private") to identify pages belonging to
non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
non-folio pages (e.g., driver buffers mapped via vm_insert*(),
remap_vmalloc_range*(), or driver ->fault(), and vDSO).

It is on top of mm-next-2026-12-16.

It is almost the end of the year, but I would like to push this out, so
that people are aware of the fundamental changes in MM.

Happy New Year! :)

Background and design
=====================

User-mapped driver/kernel pages have no anon_vma or page-cache mapping for
reverse-mapping walks; calling into rmap only maintains mapcount,
NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
rmappable-folio invariants in rmap (see the TODO in
__folio_rmap_sanity_checks() in the base tree).

For ordinary buddy-allocated folios, PG_folio is set at allocation time in
page_rmappable_folio() on every page of a non-hugetlb rmappable folio
before the folio is unfrozen, and cleared in __free_pages_prepare() before
returning the pages to the buddy allocator. Restored memfd-LUO folios and
ZONE_DEVICE folios (device-private/coherent, fsdax, devdax) set PG_folio
in their respective initialization paths. Hugetlb folios keep their own
rmap paths and do not set PG_folio.

Setting PG_folio per page aligns with the per-page memdesc direction,
where each page will carry its own type.

Overview
========

1. Preparation (patches 1-12):
   - Mark folios rmappable before unfreezing them in the folio allocators.
   - Allocate or initialize folios directly in:
       a) NOMMU ramfs (via alloc_folio_pages_exact()),
       b) SquashFS bio reads,
       c) KHO/memfd-LUO restored folios (standalone fix),
       d) nouveau and test_hmm migration destinations,
       e) Btrfs extent buffers, and
       f) device-private order-0 callers (folding zone_device_page_init()
          into zone_device_folio_init()).
   - Allocate the huge zero folio and movable_ops migration destinations
     without marking them rmappable.

2. Mark rmappable folios and remove PG_large_rmappable (patches 13-18):
   - Add PG_folio helpers and set PG_folio per-page in
     page_rmappable_folio() and folio splitting.
   - Set PG_folio on device-private/coherent, fsdax, and devdax pages,
     introducing PGMAP_FOLIO-keyed shared vmemmap tail templates so
     unmarked compound MEMORY_DEVICE_GENERIC users (e.g., mshv_vtl) keep
     PG_folio clear on shared tails.
   - Remove PG_large_rmappable, switching readers to
     folio_test_rmappable().

3. Skip rmap for non-rmappable user-mapped pages and update docs
   (patches 19-23):
   - Add folio_maybe_mapped() and convert MIPS and SH aliasing D-cache
     helpers (flushing the kernel alias in MIPS copy_user_highpage() on
     aliasing caches when PG_dcache_dirty is clear for untracked non-zero
     sources).
   - Gate rmap add, dup, and remove on folio_test_rmappable() while
     preserving refcounts, RSS, and dirty-PTE *force_flush; skip per-folio
     mlock/munlock on non-rmappable pages; return false for
     PM_MMAP_EXCLUSIVE; and fall back to PTEs in do_set_pmd().
   - Document the procfs and pagemap behavior.

4. Add debug assertions (patches 24-26):
   - Replace the __folio_rmap_sanity_checks() TODO with head and
     first/last subpage PG_folio checks, and assert PG_folio (or hugetlb
     where applicable) in folio_add_new_anon_rmap(),
     folio_move_anon_rmap(), rmap_walk(), and rmap_walk_locked().
   - Assert rmappability in __filemap_add_folio() (allowing hugetlb) and
     shmem_add_to_page_cache().

User-visible changes
====================

Non-rmappable user-mapped pages keep refcounts, RSS (RssFile/RssShmem),
and VMA-level mlock accounting (VM_LOCKED / mm->locked_vm), but no longer
participate in rmap mapcount, NR_FILE_MAPPED, or per-folio mlock/munlock:

- /proc/meminfo (Mapped), /proc/vmstat (nr_mapped), and memcg
  file_mapped/mapped_file no longer include them.
- /proc/PID/smaps and smaps_rollup: Rss is unchanged; shared non-rmappable
  pages (such as [vdso]) are accounted as Private_* and contribute their
  full (undivided) size to Pss.
- /proc/kpagecount reports 0, /proc/kpageflags clears KPF_MMAP,
  /proc/PID/pagemap clears bit 56 (PM_MMAP_EXCLUSIVE), and
  /proc/PID/numa_maps omits them from mapmax=.
- With CONFIG_TRANSPARENT_HUGEPAGE=y, removing PG_large_rmappable causes
  hwpoison-inject debugfs (hwpoison_filter()) to treat compound
  fsdax/devdax folios as KPF_THP (/proc/kpageflags still skips
  ZONE_DEVICE).
- For some multiply-mapped driver pages, losing mapcount-based sharing
  information can change move_pages() per-page status from -EACCES to
  -EBUSY, cause mbind(MPOL_MF_STRICT | MPOL_MF_MOVE) to report -EIO when
  migration is attempted and fails, and stop NUMA hinting from setting
  TNF_SHARED where sharing depends on mapcount.

THP allocation overhead
=======================

Non-atomic __SetPageFolio() marks every page of a folio at allocation
time. The measurement ran in a VM (AMD Threadripper 3960X CPU, identical
non-debug kernels without DEBUG_VM/KASAN/PAGE_OWNER/PAGE_TABLE_CHECK/
LOCKDEP, pinned to CPU 0, median of 3 runs) comparing patch 1 (before
PG_folio) against the full series:

  Benchmark                         Base      Series       Delta
  -------------------------------------------------------------------------
  folio_alloc(o0)+put (500k)       71 ns       74 ns     +3 ns   (+4.2%)
  folio_alloc(o4)+put (200k)      129 ns      171 ns    +42 ns  (+32.6%)
  folio_alloc(o9)+put (100k)     1374 ns     2023 ns   +649 ns  (+47.2%)
  batch128 o9 alloc (no zero)     467 ns     1120 ns   +653 ns (+139.8%)
  batch128 o9 free  (no zero)    1108 ns     1104 ns     -4 ns   (-0.4%)
  folio_alloc(o9|ZERO) hot       31.7 us     32.6 us   +0.9 us   (+2.8%)
  batch128 o9 alloc (ZERO)      147.5 us    148.5 us   +1.0 us   (+0.7%)
  userspace 2M THP fault        154.3 us    154.2 us   -0.1 us  (-0.06%)

The 512-page __SetPageFolio() loop adds ~650 ns (~1.27 ns/page) per 2 MiB
THP allocation (+47.2% for unzeroed alloc+free, +139.8% for isolated
unzeroed batch alloc), with no measurable increase in free time since
__free_pages_prepare() already touches every subpage. Against batched
2 MiB zeroing the increase is +0.7%, and userspace 2 MiB anonymous THP
faults (512 MiB, 20 rounds) were essentially unchanged. Folding the
marking into compound tail preparation (prep_compound_tail()) can be
explored later if unzeroed large-folio allocation overhead becomes a
concern.

Testing
=======

Runtime testing in a VM with CONFIG_DEBUG_VM=y, CONFIG_DEBUG_VM_PGFLAGS=y,
CONFIG_PAGE_TABLE_CHECK=y, page_table_check=on, and emulated devdax/fsdax
NVDIMMs (0 dmesg warnings, BUGs, bad_page, print_bad_pte, or
page_table_check errors):

- mm selftests (0 failures): cow (770 pass, 8 xfail), gup_longterm (50
  pass, GUP_TEST=y), hmm-tests (38 pass, 40 device-coherent skipped with
  test_hmm.ko), migration (6 pass), split_huge_page_test (19 pass, 43
  skip), khugepaged (76 pass, 1 skip), uffd-unit-tests (111 pass, 11
  skip), rmap (5 pass), mlock2-tests (15 pass), pagemap_ioctl (119 pass),
  ksm_functional_tests (11 pass, PROC_MEM_ALWAYS_FORCE=y), and hugetlb
  selftests (hugetlb-mmap, hugetlb-mremap, hugetlb-madvise,
  hugetlb_fault_after_madv, hugetlb-shm, hugetlb_madv_vs_map: 10 pass).
- Non-rmappable user mappings and net: compound PACKET_RX_RING (order-4)
  fork covering both 1-page and batched copy/zap paths, io_uring SQ/SQE
  mmap + fork, fork + ptrace write (CoW) into vDSO, and KVM vCPU mmap +
  mlock + fork (PM_MMAP_EXCLUSIVE == 0 verified on all four original
  non-rmappable mappings before CoW); psock_tpacket (V1/V2/V3 RX/TX),
  tcp_mmap -z -i (1 GiB zerocopy loopback), and uprobes.
- Filesystems and DAX: Btrfs remount metadata readback (256 MiB, 400
  files, drop_caches + sha256sum), XFS fsdax (-o dax=always) mmap + fork +
  ftruncate, devdax 1 GiB PUD-aligned mmap + fork, and a test module
  verifying distinct shared vmemmap tail templates (PageFolio set vs.
  clear) on the same ZONE_DEVICE node in both cold creation orders (order
  9 marked->unmarked and order 7 unmarked->marked).

Build testing:
- x86-64: full bzImage with THP=n + DEBUG_VM + HUGETLB + PAGE_TABLE_CHECK,
  NUMA=n (patch 1 and HEAD), and
  DEBUG_VM/PAGE_MAPCOUNT/THP/HUGETLB/ZONE_DEVICE combinations.
- Cross builds: riscv64 NOMMU (nommu_virt_defconfig + ramfs), MIPS32/64
  Malta, PowerPC64 LE (radix/hash 4K/64K), arm64 (4K/64K), and x86-32.

LLM use
=======

LLMs were used to plan, review, and test the patchset.

Note
===
The pages/folios restored via kho_restore_folio() in
memfd_luo_retrieve_folio() are already refcounted and can be seen by PFN
walkers, a separate fix is needed to prevent that by restoring pages/folios
in frozen state.

Signed-off-by: Zi Yan <ziy@nvidia.com>
---
Zi Yan (26):
      mm: mark folios rmappable before unfreezing them
      mm/page_alloc: add alloc_folio_pages_exact() for NOMMU
      ramfs: use alloc_folio_pages_exact() in ramfs_nommu_expand_for_mapping()
      squashfs: use folio_alloc() in squashfs_bio_read()
      mm/memfd_luo: mark restored memfd folio rmappable
      drm/nouveau: allocate folio instead of page when order is 0
      lib/test_hmm: allocate folio instead of page when order is 0
      btrfs: use btrfs_alloc_folio_array() for folio allocation
      mm/zone_device: use zone_device_folio_init() for device private folios
      mm/zone_device: convert zone_device_page_init() to zone_device_folio_init()
      mm: stop allocating zero_folio with folio_alloc()
      mm/compaction,migrate: do not mark movable_ops destination pages rmappable
      mm: add PG_folio for rmappable folios except hugetlb
      mm/zone_device: set PG_folio in zone_device_folio_init()
      fs/dax: set PG_folio on a fsdax folio at its initialization
      mm/vmemmap-optimization: support PG_folio on shared tail pages
      mm/memremap, dax: set PG_folio on devdax pages
      mm: remove PG_large_rmappable and its users
      mm: add folio_maybe_mapped() helper
      mips/mm: use folio_maybe_mapped() in aliasing D-cache helpers
      sh/mm: use folio_maybe_mapped() in aliasing D-cache helpers
      mm: skip rmap operations for non-rmappable folios/pages
      docs/mm: document procfs and pagemap behavior for non-rmappable pages
      mm/rmap: make sure only rmappable and hugetlb folios can enter rmap code
      mm/filemap: __filemap_add_folio() only gets rmappable folios and hugetlb
      mm/shmem: shmem_add_to_page_cache() only gets rmappable folios

 Documentation/admin-guide/mm/pagemap.rst  | 12 ++++++--
 Documentation/filesystems/proc.rst        | 13 ++++++--
 Documentation/mm/vmemmap-optimization.rst |  9 +++---
 arch/mips/mm/c-r4k.c                      |  2 +-
 arch/mips/mm/cache.c                      |  3 +-
 arch/mips/mm/init.c                       | 16 ++++++++--
 arch/powerpc/kvm/book3s_hv_uvmem.c        |  2 +-
 arch/sh/mm/cache-sh4.c                    |  2 +-
 arch/sh/mm/cache.c                        |  9 +++---
 drivers/dax/device.c                      | 16 ++++++++++
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c  |  2 +-
 drivers/gpu/drm/nouveau/nouveau_dmem.c    |  2 +-
 fs/btrfs/extent_io.c                      |  6 ++--
 fs/dax.c                                  | 16 +++++++++-
 fs/proc/page.c                            |  4 +--
 fs/proc/task_mmu.c                        |  3 ++
 fs/ramfs/file-nommu.c                     | 15 ++-------
 fs/squashfs/block.c                       |  8 +++--
 include/linux/gfp.h                       |  6 ++++
 include/linux/memremap.h                  | 25 +++++++++------
 include/linux/mm.h                        | 40 ++++++++++++++++++++----
 include/linux/page-flags.h                | 27 +++++++++++++---
 include/linux/rmap.h                      | 16 +++-------
 include/linux/vmemmap-optimization.h      |  5 +--
 lib/test_hmm.c                            |  3 +-
 mm/compaction.c                           |  9 ++++--
 mm/filemap.c                              |  2 ++
 mm/huge_memory.c                          | 22 ++++++-------
 mm/hugetlb.c                              |  2 +-
 mm/internal.h                             | 33 ++++++++++++++++++--
 mm/memfd_luo.c                            |  1 +
 mm/memory.c                               | 24 ++++++++++-----
 mm/mempolicy.c                            |  9 +++---
 mm/memremap.c                             | 22 ++++++++-----
 mm/migrate.c                              |  9 +++++-
 mm/migrate_device.c                       |  1 -
 mm/mlock.c                                |  3 +-
 mm/mm_init.c                              | 11 +++++--
 mm/mm_init.h                              |  2 +-
 mm/page_alloc.c                           | 51 +++++++++++++++++++++++++++++--
 mm/rmap.c                                 | 10 ++++++
 mm/shmem.c                                |  1 +
 mm/sparse-vmemmap.c                       | 15 +++++++--
 mm/vmemmap-optimization.c                 | 24 ++++++++++-----
 44 files changed, 379 insertions(+), 134 deletions(-)
---
base-commit: f9da99da569df51c36eaadb488334009533e9858
change-id: 20261011-add_pg_folio-256def804701

Best regards,
--  
Yan, Zi

