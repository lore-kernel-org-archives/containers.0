Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620683;
	b=mnDX5otpZdmkDzZgK6vNPHOa7/2OH7n/0z6o6clTc09DJgkOH8kgtCSZ5u5QQxdSNDRd
	 kSfUaLndDsdgHHNcx+xxJ+GXWjL5wfDV+LDLMui9XWPVERg8dHr7g8tODP64x89/KHHEs
	 Kf89lRwtWg44+90YsEabdp2U/j6/I9BjCNNUtg2Jndz2EdRQJhK4TuSfm9IvfS8mCMUE8
	 6iOlxsvxViART0eerNbAtC9CoZ+ozjnEN/3ZaK+uk6mAbKY2j36yyhwqz2Sqxp1tnvjx+
	 CUuENq/eU4PQ1UqxrmXQVZ8B2+ztRjvp7MlAlP+VDHtxd7OLRx1XjcD8b8f976i+X3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620683;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=3KdkUN2zJbxTaW6rbtBJLlQL0sAfPFQyghJ0o5ISTQA=;
	b=QgE05xAZXJSJ2oJpermwluATpTpX2osS6JHAS6rkb/cKYAazAmzbar1v7gzy/GSBEul/
	 mTavXzziMDir4lPWtp8Zid2B3dLsqyuYWrZQNa8K3I65vd00lD3A9vNtLvKtmrP3jCjvx
	 GN2rQZ3W/9WjwtHHeVD2HD0P9FqRZfBeeNhFJ9tLgWLcBbuauMTnmmZPj1nCeWwF2ZPXG
	 RlBZlpmRPq0cHiVdNW2RMPk6J5ZkAXZIpH3uFIJA12i33l1QgycETLPOkeBkqsA1bBajs
	 OBZyWxfb4sQUN0GBwhyaHiXxt4mMUx0Pvaxh6mSdpAdgR2Wq9jJpu4yy51SJ+gGdPlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQoHcibD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18976606A31F;
	Mon,  7 Dec 2026 05:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQoHcibD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5B61F00936;
	Mon,  7 Dec 2026 05:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620682;
	bh=3KdkUN2zJbxTaW6rbtBJLlQL0sAfPFQyghJ0o5ISTQA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gQoHcibDmw9/Uu/MjLZzAebtMXjY+tZg0eOS3TYjGgzBSmEiLDvAWKPffVl+xVMGj
	 tRdDfqv7ZLXYRmB210sbxAebo6MrhLG+2DX5otJjNyFuGG8uozJBQtQZ/2ybQaFzr4
	 8EkoTYkaOgNkcx7onod35fTaQp69v/RWIO4FJjzxX1rycD3LNp5nwv2Lvbk+YZ8uke
	 w6nR0fk5XfF326ot3m2e0le5CkQTYut0GY0J48bZZ2hD69nmAViLCEOTYfxl+rrnnQ
	 0T9mWqDrTY5PPyDBOzkodMDrLZyPLr3wm2gaBR9T2tGF4U9x6CGyvGEIr+2kFFxDuY
	 TCxhEOGRoGClQ==
Content-Type: multipart/mixed; boundary="===============5393215356600293246=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <415f6719f82fe8ce8daa1cc08ba28350d375c540b51270424a7b5cb18e3f4563@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-2-jarkko@kernel.org>
References: <20261207044042.3902629-2-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 01/29] userns: Factor out idmap validation and commit helpers
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:17:56 +0000 (UTC)

--===============5393215356600293246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> userns: Factor out idmap validation and commit helpers

TL;DR: Nit only: the smp_wmb() comment in commit_new_idmap() omits
copy_mnt_idmap() as a lockless reader that pairs with it. Not a bug; list it
or describe the protocol.

> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c

[ ... ]

> +static void commit_new_idmap(struct uid_gid_map *map,
> +			     struct uid_gid_map *new_map)
> +{
> +	if (new_map->nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS) {
> +		memcpy(map->extent, new_map->extent,
> +		       new_map->nr_extents * sizeof(new_map->extent[0]));
> +	} else {
> +		map->forward = new_map->forward;
> +		map->reverse = new_map->reverse;
> +	}
> +	/*
> +	 * Pairs with smp_rmb() in map_id_range_down(), map_id_range_up(),
> +	 * and m_start().
> +	 */
> +	smp_wmb();
> +	map->nr_extents = new_map->nr_extents;

This isn't a bug, but the list of readers in this comment looks incomplete.

copy_mnt_idmap() in fs/mnt_idmapping.c also reads the published map locklessly
and pairs with this smp_wmb():

    u32 nr_extents = READ_ONCE(map_from->nr_extents);
    /* Pairs with smp_wmb() when writing the idmapping. */
    smp_rmb();

Could copy_mnt_idmap() be added to the list, or could the comment describe
the protocol instead (extents and pointers are published before nr_extents)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============5393215356600293246==--
