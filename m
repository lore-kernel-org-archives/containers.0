Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585644;
	b=XZc6NW3deb8hWB0ISyh7cLw0QoF4N49vrbKfSSzKm3HEMKV+0FooOnHJI6BsEt7GOPqX
	 bWRGcZkpLA5HBmMX2kae74wKQcLRclg1+zE+yFWeJBs1Pw/QH5hJ12wh8XQZIiuEWBZEk
	 pgyQHy2U6H37VBAEWRUJR/a25wSWwUFslFpsU0hcA+yZpAetZCy083L2se5/EKTW2B8og
	 LmFilThvdiDvHK5U+JmnJ4G7WNVgUQNOP2bDDUqSqmvLjuBTAxqBs0D2TlvAlHjSGKMN2
	 89Hf0r4CkbyBHkX79UKY6n4v4mMI7jzn8ex1WzfCyUtch1RVam7q6tAC03Kc44eHxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585644;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gc06dDAp28k5p8ZYIYquRzeMqXIH9w9oiuzVgpCF6OM=;
	b=JBSjmESLEiAKDZ/BnJNHWC+awp2kFXQvq2csbH6zSX/bbtGwc15XgAkQtbaCKoPJ7C+R
	 uraiwTDJOhcKH6on0PC/tIpNY1RucV6weaYgQooPFxGl4cMURZCfjbGF4HGA1KZrN5Ss5
	 pQ9NeVOFx9QeuxWQFKUodNmnBGnAgbvWTY6vuiqAtjSJihz/9AWrxtrrLCVMmOnUHdlK5
	 1EsRBz6gsBPbQqMDONToBmVrVOqJcPvVwCglMDbITdweNYIIXX5JeSWzYUnoYh9Aopjxl
	 CD6eOe26gYfQH8sGjKgVCYH+UYX3VZSz5QSFX7i5CK5SqNgX4RZN5IdzYkURvc/j0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNovOyOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5E5606A32D;
	Fri, 18 Dec 2026 09:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNovOyOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C29A1F000DC;
	Fri, 18 Dec 2026 09:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585644;
	bh=gc06dDAp28k5p8ZYIYquRzeMqXIH9w9oiuzVgpCF6OM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oNovOyORmlFEsZXMzZU0FsLMv6Flss4a0vSbJO01fMmVyhTyIwExqXZf85Fgq+3PO
	 azcSmD8JUtsNloQ2s2zupZNLwzhQeF2PC20Im1x7fUBS6GpDfEG87rpODQaIB+Rjgs
	 vFXclmklfe+20A7HzEWk/ZBpjqPL/sc5pvQKTbKK1LytfpGci1rdEYgWDDOaisk6NC
	 hoikpYRhl0aUBTfNebT5EN3znT4FTgK4munAOovv69lQzKkJxihRt/RF15dafeqKpa
	 gf3jmztpQQOSByRdHVJwcZL9UKjSramB8mFE7M24wk+Nza6GzG06GN+U9MdmQ20Lh3
	 mZyfJxXOjGXkw==
Date: Fri, 18 Dec 2026 10:20:35 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andy Lutomirski <luto@amacapital.net>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, Jonathan Calmels <jcalmels@3xx0.net>, 
	Jann Horn <jannh@google.com>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
Message-ID: <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>

On Thu, Dec 10, 2026 at 07:14:46AM -0800, Andy Lutomirski wrote:
> 
> 
> > On Dec 10, 2026, at 6:27 AM, Christian Brauner <brauner@kernel.org> wrote:
> > 
> > ﻿On Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
> >> I'm thinking that this isn't a problem (except with LSMs, and I have
> >> that covered).  So I actually suggest relaxing the rule so that
> >> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
> >> allowed, mostly for consistency.  (I'm less comfortable with it
> >> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
> >> least the way I've structured it.)
> >> 
> >> What do you think?
> > 
> > Yeah, that sounds totally fine. The caller owns the new user namespace.
> > Which means they have CAP_KILL over everything. So they can already
> > kill(2) whatever autokill would kill.
> 
> I feel silly :)  I came up with a far more elaborate argument that the
> caller could still kill the target, but yours is much more
> straightforward.  I’ll update the comments and such and send it out.

An LLM might be the only thing left able to understand all the reasons
for why X holds privilege over Y. ;)
